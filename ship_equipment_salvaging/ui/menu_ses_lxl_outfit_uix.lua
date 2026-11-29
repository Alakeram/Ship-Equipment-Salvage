-- Ship Equipment Salvaging
-- Drone refit planner, any ship size (L/XL update BETA, md/ses_lxl_outfit.xml).
--
-- The read-only Ship Configuration menu shows a player ship. Slots and
-- turret/shield/engine groups can be filled, emptied or swapped natively per
-- group; new parts come from the SES salvage inventory, removed parts go back
-- to it. Nothing is sent per click: on Order Refit the whole plan is saved as
-- a temporary local loadout and its id goes to MD, which loads it, applies it
-- after the drones' work and settles the exact net change per ware. Only
-- active while MD has a refit session open; the EVA/regulator planner
-- (menu_ses_m5_native_planners_uix.lua) returns nil for this planner kind.

local ffi = require("ffi")
local C = ffi.C

local ModLua = {}

pcall(ffi.cdef, [[
	typedef uint64_t UniverseID;
	UniverseID GetPlayerID(void);
	bool IsUpgradeGroupMacroCompatible(UniverseID destructibleid, const char* macroname, const char* path, const char* group, const char* upgradetypename, const char* upgrademacroname);
	bool IsUpgradeMacroCompatible(UniverseID objectid, UniverseID moduleid, const char* macroname, bool ismodule, const char* upgradetypename, size_t slot, const char* upgrademacroname);
	bool IsVirtualUpgradeMacroCompatible(UniverseID defensibleid, const char* macroname, const char* upgradetypename, size_t slot, const char* upgrademacroname);
	typedef struct { const char* id; const char* name; const char* iconid; bool deleteable; } UILoadoutInfo;
	uint32_t GetNumLoadoutsInfo(UniverseID componentid, const char* macroname);
	uint32_t GetLoadoutsInfo(UILoadoutInfo* result, uint32_t resultlen, UniverseID componentid, const char* macroname);
	bool RemoveLoadout(const char* source, const char* macroname, const char* localid);
]])
pcall(ffi.cdef, [[void SaveLoadout2(const char* macroname, UILoadout2 uiloadout, const char* source, const char* id, bool overwrite, const char* name, const char* desc);]])

local SES_TEXT_PAGE = 1171361
local VERSION = "v510"
local BLACKBOARD = "$SES_LXL_Outfit_Data"
-- Categories counted for the plan. Grouped turrets and shields live only in
-- their group entries; engines (a pseudogroup) are counted by slot.
local COUNTED_TYPES = { "weapon", "turret", "shield", "engine", "thruster", "turretgroup", "shieldgroup" }
local CATEGORY_TYPE = { weapons = "weapon", shields = "shield", engines = "engine", thrusters = "thruster", turrets = "turret" }

local shipConfigurationMenu = nil
local session = nil -- { token, inventory = { [macro] = row }, installed = { [macro] = row }, catalysts, beam }
local baseline = nil -- copy of the menu's upgrade plan when the planner opened
local baselineObject = nil

local function sesText(id, fallback)
	if ReadText then
		local ok, value = pcall(ReadText, SES_TEXT_PAGE, id)
		if ok and value and value ~= "" then return value end
	end
	return fallback or ""
end

local function sesFormat(id, fallback, ...)
	local ok, value = pcall(string.format, sesText(id, fallback), ...)
	if ok then return value end
	local fallbackOK, fallbackValue = pcall(string.format, fallback or "", ...)
	return fallbackOK and fallbackValue or (fallback or "")
end

-- Ship Configuration shows a weapon's Mk on the tile's second line, which the
-- SES "Saved" receipt replaces; put the Mk in front of the receipt instead.
local function savedTileText(name, macro, count)
	local text = sesFormat(472, "%s\nSaved: %d", name, count)
	local mk = 0
	if macro and macro ~= "" and GetMacroData then
		local ok, value = pcall(GetMacroData, macro, "mk")
		if ok then mk = tonumber(value) or 0 end
	end
	if mk <= 0 or not ReadText then return text end
	local ok, mkText = pcall(ReadText, 20111, 100 * mk + 1)
	if not ok or not mkText or mkText == "" or string.find(tostring(name), mkText, 1, true) then return text end
	local first, rest = string.match(text, "^([^\n]*)\n(.*)$")
	if not first then return text end
	return first .. "\n" .. mkText .. "  |  " .. rest
end

-- Diagnostics go to the debug log ([SES][LXL UI]); harmless when not logging.
local function emit(control, param)
	if DebugError then
		DebugError("[SES][LXL UI] " .. tostring(control) .. " " .. tostring(param or ""))
	end
end

local function field(item, key)
	if type(item) ~= "table" then return nil end
	if item[key] ~= nil then return item[key] end
	return item["$" .. key]
end

local function numeric(value)
	return math.max(0, math.floor(tonumber(value) or 0))
end

local function split(value)
	local fields = {}
	for part in string.gmatch(tostring(value or "") .. ";", "(.-);") do
		table.insert(fields, part)
	end
	return fields
end

local function active()
	return session ~= nil and shipConfigurationMenu ~= nil and shipConfigurationMenu.mode == "upgrade" and shipConfigurationMenu.isReadOnly
end

local function loadSession(token)
	if not GetNPCBlackboard or not C.GetPlayerID then return nil end
	local ok, data = pcall(GetNPCBlackboard, ConvertStringTo64Bit(tostring(C.GetPlayerID())), BLACKBOARD)
	if not ok or type(data) ~= "table" or tostring(field(data, "token") or "") ~= token then return nil end
	local function rows(key)
		local result = {}
		for _, row in ipairs(field(data, key) or {}) do
			local macro = tostring(field(row, "macro") or "")
			if macro ~= "" then
				result[macro] = {
					macro = macro,
					wareid = tostring(field(row, "wareid") or ""),
					name = tostring(field(row, "name") or macro),
					category = tostring(field(row, "category") or ""),
					count = numeric(field(row, "count")),
					cost = math.max(1, numeric(field(row, "cost"))),
				}
			end
		end
		return result
	end
	return {
		token = token,
		inventory = rows("inventory"),
		installed = rows("installed"),
		catalysts = numeric(field(data, "catalysts")),
		beam = numeric(field(data, "beam")),
	}
end

-- Catalysts per piece (by part size, from MD) and a display name.
local function partCost(macro)
	local item = session and (session.inventory[macro] or session.installed[macro]) or nil
	return item and item.cost or 2
end

local function partName(macro)
	local item = session and (session.inventory[macro] or session.installed[macro]) or nil
	return item and item.name or GetMacroData(macro, "name") or macro
end

-- ============ Plan bookkeeping ============

local function planEntry(plan, upgradetype, slot)
	local typeplan = type(plan) == "table" and plan[upgradetype] or nil
	local entry = type(typeplan) == "table" and typeplan[slot] or nil
	return type(entry) == "table" and entry or {}
end

-- Net change per macro compared with the installed state (MD settles the same
-- net change per ware): adds need saved copies and Bonding Catalysts, removes
-- go back to the inventory for Beam Catalysts. A part moved from one mount to
-- another nets out.
local function computePlan()
	local menu = shipConfigurationMenu
	local result = { net = {}, adds = {}, removes = {}, pieces = 0, removed = 0, cost = 0, beamcost = 0, short = false }
	if not menu or type(menu.upgradeplan) ~= "table" or type(baseline) ~= "table" then
		return result
	end
	local function change(macro, count)
		if macro == "" or count == 0 then return end
		result.net[macro] = (result.net[macro] or 0) + count
	end
	for _, upgradetype in ipairs(COUNTED_TYPES) do
		local typeplan = menu.upgradeplan[upgradetype]
		if type(typeplan) == "table" then
			for slot, entry in pairs(typeplan) do
				local base = planEntry(baseline, upgradetype, slot)
				local planMacro = tostring(entry.macro or "")
				local baseMacro = tostring(base.macro or "")
				if entry.count ~= nil then
					change(baseMacro, -numeric(base.count))
					change(planMacro, numeric(entry.count))
				elseif planMacro ~= baseMacro then
					change(baseMacro, -1)
					change(planMacro, 1)
				end
			end
		end
	end
	for macro, count in pairs(result.net) do
		if count > 0 then
			local item = session and session.inventory[macro] or nil
			result.adds[macro] = count
			result.pieces = result.pieces + count
			result.cost = result.cost + count * partCost(macro)
			if not item or item.count < count then
				result.short = true
			end
		elseif count < 0 then
			result.removes[macro] = -count
			result.removed = result.removed - count
			result.beamcost = result.beamcost - count * partCost(macro)
		end
	end
	if session and (result.cost > session.catalysts or result.beamcost > session.beam) then
		result.short = true
	end
	return result
end

-- Copies of macro the plan can still place: saved copies plus parts the plan
-- already takes off, minus copies the plan already places.
local function available(plan, macro)
	local item = session and session.inventory[macro] or nil
	return (item and item.count or 0) - (plan.net[macro] or 0)
end

local function refreshMenu()
	local menu = shipConfigurationMenu
	if not menu then return end
	pcall(function()
		menu.newShipStats = false
		if menu.holomap and menu.holomap ~= 0 and Helper and Helper.callLoadoutFunction then
			Helper.callLoadoutFunction(menu.upgradeplan, nil, function(loadout, _)
				return C.UpdateObjectConfigurationMap(menu.holomap, menu.object, 0, menu.macro, false, loadout)
			end)
		end
		if menu.refreshMenu then menu.refreshMenu() elseif menu.displayMenu then menu.displayMenu() end
	end)
end

local function slotCompatible(menu, upgradetype, slot, macro, grouped)
	local ok, compatible
	if grouped then
		local group = type(menu.groups) == "table" and menu.groups[slot] or nil
		if type(group) ~= "table" or tostring(group.path or "") == "" then return false end
		local info = Helper.findUpgradeType(upgradetype)
		ok, compatible = pcall(C.IsUpgradeGroupMacroCompatible, menu.object, menu.macro, group.path, group.group, info and info.grouptype or upgradetype, macro)
	elseif upgradetype == "thruster" then
		ok, compatible = pcall(C.IsVirtualUpgradeMacroCompatible, menu.object, menu.macro, upgradetype, slot, macro)
	else
		ok, compatible = pcall(C.IsUpgradeMacroCompatible, menu.object, 0, menu.macro, false, upgradetype, slot, macro)
	end
	return ok and compatible == true
end

-- Engines are one merged choice for all engine slots: fill every engine group.
local function engineGroups(menu)
	local groups = {}
	for index, entry in pairs(type(menu.upgradeplan.enginegroup) == "table" and menu.upgradeplan.enginegroup or {}) do
		local data = type(menu.groups) == "table" and menu.groups[index] and menu.groups[index].engine or nil
		if type(data) == "table" and numeric(data.total) > 0 then
			table.insert(groups, { index = index, total = numeric(data.total), base = planEntry(baseline, "enginegroup", index) })
		end
	end
	return groups
end

-- The physical slots one tile stands for: all engine slots of an S/M ship (one
-- merged choice, as vanilla), a whole missile bank, otherwise the slot itself.
local function linkedSlots(menu, upgradetype, slot)
	local slots = type(menu.slots) == "table" and menu.slots[upgradetype] or nil
	local result = {}
	if type(slots) == "table" then
		local info = Helper.findUpgradeType(upgradetype)
		if info and info.mergeslots then
			for index in ipairs(slots) do table.insert(result, index) end
		elseif type(slots.mergedslotindices) == "table" and slots.mergedslotindices[slot] then
			for index in pairs(slots.mergedslotindices) do table.insert(result, index) end
			table.sort(result)
		end
	end
	if #result == 0 then result[1] = slot end
	return result
end

-- What one tile would do: what is installed (baseline), what the plan holds
-- now, and how many pieces a new part fills.
local function tileState(button)
	local menu = shipConfigurationMenu
	local upgradetype = tostring(button.upgradetype or "")
	local slot = numeric(button.slot)
	local info = Helper.findUpgradeType(upgradetype)
	local state = { upgradetype = upgradetype, slot = slot, grouped = button.grouped == true, installed = "", planned = "", baseCount = 0, planCount = 0 }
	-- S/M ships have no engine groups: their engines are plain merged slots.
	local groups = (upgradetype == "engine" or upgradetype == "enginegroup") and engineGroups(menu) or {}
	if #groups > 0 then
		state.kind = "engines"
		state.groups = groups
		state.need = 0
		for _, group in ipairs(state.groups) do
			state.need = state.need + group.total
			if numeric(group.base.count) > 0 then
				state.installed = tostring(group.base.macro or "")
				state.baseCount = state.baseCount + numeric(group.base.count)
			end
			local plan = planEntry(menu.upgradeplan, "enginegroup", group.index)
			if numeric(plan.count) > 0 and tostring(plan.macro or "") ~= "" then
				state.planned = tostring(plan.macro)
				state.planCount = state.planCount + numeric(plan.count)
			end
		end
	elseif state.grouped then
		state.kind = "group"
		local data = type(menu.groups) == "table" and menu.groups[slot] and info and menu.groups[slot][info.grouptype] or nil
		state.total = type(data) == "table" and numeric(data.total) or 0
		local base = planEntry(baseline, upgradetype, slot)
		state.baseCount = numeric(base.count)
		state.installed = state.baseCount > 0 and tostring(base.macro or "") or ""
		local plan = planEntry(menu.upgradeplan, upgradetype, slot)
		state.planCount = numeric(plan.count)
		state.planned = state.planCount > 0 and tostring(plan.macro or "") or ""
	else
		state.kind = "slot"
		state.slots = linkedSlots(menu, upgradetype, slot)
		for _, index in ipairs(state.slots) do
			local base = tostring(planEntry(baseline, upgradetype, index).macro or "")
			local planned = tostring(planEntry(menu.upgradeplan, upgradetype, index).macro or "")
			if base ~= "" then
				if state.installed == "" then state.installed = base end
				state.baseCount = state.baseCount + 1
			end
			if planned ~= "" then
				if state.planned == "" then state.planned = planned end
				state.planCount = state.planCount + 1
			end
		end
		state.need = #state.slots
	end
	-- The tile shows exactly what is installed.
	state.unchanged = state.planned == state.installed and state.planCount == state.baseCount
	return state
end

-- Whether the installed part(s) of this tile carry an equipment mod.
local function tileModded(menu, state)
	local ok, modded = pcall(function()
		if state.kind == "engines" then
			for _, group in ipairs(state.groups) do
				if menu.checkMod("engine", menu.groups[group.index].engine.currentcomponent, true) then return true end
			end
			return false
		elseif state.kind == "group" then
			local grouptype = Helper.findUpgradeType(state.upgradetype).grouptype
			return menu.checkMod(grouptype, menu.groups[state.slot][grouptype].currentcomponent, true)
		end
		for _, index in ipairs(state.slots) do
			if menu.checkMod(state.upgradetype, menu.slots[state.upgradetype][index].component) then return true end
		end
		return false
	end)
	return ok and modded == true
end

-- Put the installed part(s) back in the plan.
local function restoreTile(state)
	local menu = shipConfigurationMenu
	local ok, err = pcall(function()
		if state.kind == "engines" then
			for _, group in ipairs(state.groups) do
				local macro = numeric(group.base.count) > 0 and tostring(group.base.macro or "") or ""
				menu.buttonSelectGroupUpgrade("enginegroup", group.index, macro, nil, nil)
				if macro ~= "" then menu.upgradeplan.enginegroup[group.index].count = numeric(group.base.count) end
			end
		elseif state.kind == "group" then
			menu.buttonSelectGroupUpgrade(state.upgradetype, state.slot, state.installed, nil, nil)
			if state.installed ~= "" then menu.upgradeplan[state.upgradetype][state.slot].count = state.baseCount end
		else
			for _, index in ipairs(state.slots) do
				menu.setSlotMacro(state.upgradetype, index, tostring(planEntry(baseline, state.upgradetype, index).macro or ""))
			end
		end
	end)
	if not ok then emit("restore_failed", tostring(err)) end
	refreshMenu()
end

local function setTile(state, macro, count)
	local menu = shipConfigurationMenu
	local ok, err = pcall(function()
		if state.kind == "engines" then
			for _, group in ipairs(state.groups) do
				menu.buttonSelectGroupUpgrade("enginegroup", group.index, macro, nil, nil)
				if macro ~= "" then menu.upgradeplan.enginegroup[group.index].count = group.total end
			end
		elseif state.kind == "group" then
			menu.buttonSelectGroupUpgrade(state.upgradetype, state.slot, macro, nil, nil)
			if macro ~= "" then menu.upgradeplan[state.upgradetype][state.slot].count = count end
		else
			for _, index in ipairs(state.slots) do
				menu.setSlotMacro(state.upgradetype, index, macro)
			end
		end
	end)
	if not ok then emit("settile_failed", tostring(err)) end
	refreshMenu()
end

-- ============ UIX callbacks ============

function ModLua.getDataAndDisplay_on_assemble_possible_upgrades(data)
	if not session or type(data) ~= "table" or not data.isreadonly or type(data.upgradewares) ~= "table" then
		return nil
	end
	-- Keep what is fitted (the Overview needs it) and offer the saved parts as
	-- provider stock; the tile callback decides what can be used.
	for _, upgradetype in ipairs({ "weapon", "shield", "engine", "thruster", "turret" }) do
		local kept = {}
		for _, entry in ipairs(type(data.upgradewares[upgradetype]) == "table" and data.upgradewares[upgradetype] or {}) do
			if not entry.isFromShipyard and numeric(entry.objectamount) > 0 and tostring(entry.macro or "") ~= "" then
				table.insert(kept, entry)
			end
		end
		data.upgradewares[upgradetype] = kept
	end
	for macro, item in pairs(session.inventory) do
		local upgradetype = CATEGORY_TYPE[item.category]
		if upgradetype then
			local existing
			for _, entry in ipairs(data.upgradewares[upgradetype]) do
				if entry.macro == macro then existing = entry break end
			end
			if existing then
				existing.objectamount = item.count
				existing.isFromShipyard = true
			else
				table.insert(data.upgradewares[upgradetype], { ware = item.wareid, macro = macro, name = item.name, objectamount = item.count, isFromShipyard = true })
			end
		end
	end
	return { upgradewares = data.upgradewares }
end

function ModLua.displaySlots_on_create_upgrade_button(button)
	if not active() or type(button) ~= "table" or type(baseline) ~= "table" then
		return nil
	end
	local menu = shipConfigurationMenu
	local macro = tostring(button.macro or "")
	local state = tileState(button)
	local plannedText = sesText(1292, "Planned. Select it again to take it out of the plan.")
	-- The read-only menu has no empty tile (vanilla adds it only when editable).
	if macro == "" then
		return nil
	end
	-- Modded parts stay as they are, as in the vanilla editable menu (checkMod).
	if state.baseCount > 0 and tileModded(menu, state) then
		return { active = macro == state.installed, useable = false, mouseovertext = sesText(1298, "This part carries an equipment mod. Dismantle the mod before refitting it.") }
	end
	-- The installed part: select it to take it off (back to the inventory, as
	-- S/M salvage selects installed tiles), select it again to keep it.
	if macro == state.installed then
		if state.unchanged then
			return {
				active = true,
				useable = true,
				mouseovertext = sesFormat(1286, "Select to remove: back to the salvage inventory  |  Beam Catalysts: %d each", partCost(state.installed)),
				onclick = function() setTile(state, "", 0) end,
			}
		end
		return { active = true, useable = true, mouseovertext = sesText(1294, "Removed. Select it again to keep it on the ship."), onclick = function() restoreTile(state) end }
	end
	local plan = computePlan()
	local remaining = available(plan, macro)
	local item = session.inventory[macro]
	local name = partName(macro)
	-- A new part planned here: select again to go back to what is installed.
	if macro == state.planned then
		return { active = true, useable = true, mouseovertext = plannedText, extratext = savedTileText(name, macro, math.max(0, remaining)), onclick = function() restoreTile(state) end }
	end
	if not item and remaining <= 0 then
		return { active = false, useable = false, mouseovertext = sesText(458, "No saved copy is available in the SES salvage inventory.") }
	end
	local fills
	if state.kind == "group" then
		fills = math.min(state.total, remaining)
	else
		fills = state.need
	end
	local compatible
	if state.kind == "engines" then
		compatible = #state.groups > 0
		for _, group in ipairs(state.groups) do
			compatible = compatible and slotCompatible(menu, "enginegroup", group.index, macro, true)
		end
	elseif state.kind == "slot" then
		compatible = true
		for _, index in ipairs(state.slots) do
			compatible = compatible and slotCompatible(menu, state.upgradetype, index, macro, false)
		end
	else
		compatible = slotCompatible(menu, state.upgradetype, state.slot, macro, state.grouped)
	end
	local canAdd = compatible and fills >= 1 and remaining >= (state.kind == "group" and 1 or fills)
	local status = sesFormat(1287, "Saved: %d  |  Fills: %d  |  Bonding Catalysts: %d each", math.max(0, remaining), math.max(0, fills), partCost(macro))
	if not compatible then
		status = sesFormat(465, "Not compatible with the selected slot  |  %s", status)
	end
	return {
		active = compatible,
		useable = canAdd,
		mouseovertext = status,
		extratext = savedTileText(name, macro, math.max(0, remaining)),
		onclick = canAdd and function() setTile(state, macro, fills) end or nil,
	}
end

local function findLoadoutId(menu, name)
	local found
	pcall(function()
		local n = C.GetNumLoadoutsInfo(menu.object, menu.macro)
		local buf = ffi.new("UILoadoutInfo[?]", n)
		n = C.GetLoadoutsInfo(buf, n, menu.object, menu.macro)
		for i = 0, n - 1 do
			if ffi.string(buf[i].name) == name then found = ffi.string(buf[i].id) end
		end
	end)
	return found
end

local function orderInstallation()
	local menu = shipConfigurationMenu
	local plan = computePlan()
	if not active() or plan.short or plan.pieces + plan.removed == 0 then return end
	local name = "SES L/XL refit " .. session.token
	-- In modify mode menu.macro is "", so save under the ship's macro (as vanilla buttonSave does).
	local macro = (menu.macro ~= "") and menu.macro or GetComponentData(ConvertStringToLuaID(tostring(menu.object)), "macro")
	local saved = macro and pcall(function()
		Helper.callLoadoutFunction(menu.upgradeplan, nil, function(loadout)
			return C.SaveLoadout2(macro, loadout, "local", "player", false, name, "")
		end, nil, "UILoadout2")
	end)
	local id = saved and findLoadoutId(menu, name) or nil
	emit("confirm", "saved=" .. tostring(saved) .. ", macro=" .. tostring(macro) .. ", id=" .. tostring(id) .. ", pieces=" .. plan.pieces .. ", cost=" .. plan.cost .. ", removed=" .. plan.removed .. ", beam=" .. plan.beamcost)
	if not id or not AddUITriggeredEvent then return end
	pcall(AddUITriggeredEvent, "SES_LXL_Outfit", "confirm", { 1, session.token, id, plan.pieces, plan.cost, plan.removed, plan.beamcost })
	session = nil
	baseline = nil
	pcall(menu.onCloseElement, "close")
end

local function injectPossibleMacros(menu)
	local byType = {}
	for macro, item in pairs(session.inventory) do
		local upgradetype = CATEGORY_TYPE[item.category]
		if upgradetype then
			byType[upgradetype] = byType[upgradetype] or {}
			byType[upgradetype][macro] = true
		end
	end
	local function merge(possiblemacros, macroset, isCompatible)
		if type(possiblemacros) ~= "table" or type(macroset) ~= "table" then return end
		local present = {}
		for _, macro in ipairs(possiblemacros) do present[macro] = true end
		for macro in pairs(macroset) do
			if not present[macro] and isCompatible(macro) then
				table.insert(possiblemacros, macro)
				present[macro] = true
			end
		end
		table.sort(possiblemacros, Helper.sortMacroRaceAndShortname)
	end
	for upgradetype, slots in pairs(type(menu.slots) == "table" and menu.slots or {}) do
		for slotIndex, slot in ipairs(type(slots) == "table" and slots or {}) do
			merge(slot.possiblemacros, byType[upgradetype], function(macro) return slotCompatible(menu, upgradetype, slotIndex, macro, false) end)
		end
	end
	for groupIndex, group in ipairs(type(menu.groups) == "table" and menu.groups or {}) do
		for grouptype, groupdata in pairs(type(group) == "table" and group or {}) do
			if type(groupdata) == "table" and type(groupdata.possiblemacros) == "table" then
				local info = Helper.findUpgradeType(grouptype .. "group")
				merge(groupdata.possiblemacros, byType[grouptype], function(macro)
					return slotCompatible(menu, info and info.type or (grouptype .. "group"), groupIndex, macro, true)
				end)
			end
		end
	end
end

function ModLua.createTitleBar_on_create_controls(frame, ftable, _, menu, data)
	if not session or not menu or menu.mode ~= "upgrade" or not menu.isReadOnly or not ftable then
		return
	end
	shipConfigurationMenu = menu
	-- The installed state is the plan the menu opened with.
	if type(baseline) ~= "table" or baselineObject ~= tostring(menu.object) then
		baseline = Helper.tableCopy(menu.upgradeplan, 3)
		baselineObject = tostring(menu.object)
	end
	local wares = ModLua.getDataAndDisplay_on_assemble_possible_upgrades({ upgradewares = menu.upgradewares, isreadonly = menu.isReadOnly })
	if wares and wares.upgradewares then menu.upgradewares = wares.upgradewares end
	injectPossibleMacros(menu)
	if ftable.sesLxlOutfitControlsAdded then return end
	ftable.sesLxlOutfitControlsAdded = true

	local ok, err = pcall(function()
		local plan = computePlan()
		local planData = menu.planData or {}
		local panel = frame:addTable(4, {
			tabOrder = 19,
			width = tonumber(planData.width) or (Helper.viewWidth * 0.24),
			x = tonumber(planData.offsetX) or (Helper.viewWidth * 0.75),
			y = 0,
			reserveScrollBar = false,
			backgroundID = "solid",
			backgroundColor = Color["table_background_3d_editor"],
		})
		panel:setColWidthPercent(1, 34)
		panel:setColWidthPercent(2, 24)
		panel:setColWidthPercent(3, 21)
		local row = panel:addRow(false, { fixed = true, bgColor = Color["row_title_background"] })
		row[1]:setColSpan(4):createText(sesText(1284, "Planned Refit"), { font = Helper.standardFontBold, titleColor = Color["row_title"] })
		-- Installs first, then removals.
		local lines = {}
		for _, set in ipairs({ { entries = plan.adds, sign = "+ ", color = Color["text_positive"] }, { entries = plan.removes, sign = "- ", color = Color["text_negative"] } }) do
			local sorted = {}
			for macro, count in pairs(set.entries) do
				table.insert(sorted, set.sign .. count .. " x " .. partName(macro))
			end
			table.sort(sorted)
			for _, text in ipairs(sorted) do
				table.insert(lines, { text = text, color = set.color })
			end
		end
		if #lines == 0 then
			row = panel:addRow(false, { fixed = true })
			row[1]:setColSpan(4):createText(sesText(443, "-- No pending equipment --"), { halign = "center" })
		end
		for index, line in ipairs(lines) do
			if index > 5 then
				row = panel:addRow(false, { fixed = true })
				row[1]:setColSpan(4):createText(sesFormat(444, "+ %d more planned item(s)", #lines - 5), { color = Color["text_positive"] })
				break
			end
			row = panel:addRow(false, { fixed = true })
			row[1]:setColSpan(4):createText(line.text, { color = line.color })
		end
		if plan.short then
			row = panel:addRow(false, { fixed = true })
			row[1]:setColSpan(4):createText(sesText(1293, "Not enough saved parts or catalysts for this plan."), { color = Color["text_error"], wordwrap = true })
		end
		row = panel:addRow(true, { fixed = true })
		row[1]:createText(sesFormat(1297, "Bonding: %d / %d\nBeam: %d / %d", plan.cost, session.catalysts, plan.beamcost, session.beam), { halign = "center", wordwrap = true, height = 2 * Helper.standardTextHeight })
		row[2]:createButton({ active = plan.pieces + plan.removed > 0 }):setText(sesText(115, "Clear Plan"), { halign = "center" })
		row[2].handlers.onClick = function()
			if type(baseline) == "table" and menu.getDataAndDisplay then
				pcall(menu.getDataAndDisplay, Helper.tableCopy(baseline, 3), nil, nil, nil, true)
			end
		end
		row[3]:setColSpan(2):createButton({ active = not plan.short and plan.pieces + plan.removed > 0 }):setText(sesText(1285, "Order Refit"), { halign = "center" })
		row[3].handlers.onClick = orderInstallation
		local closeButtonHeight = Helper.scaleY(Helper.standardButtonHeight)
		local bottomOffset = tonumber(planData.offsetY) or Helper.frameBorder
		panel.properties.y = Helper.viewHeight - closeButtonHeight - panel:getFullHeight() - (2 * Helper.borderSize) - bottomOffset
	end)
	if not ok then
		emit("controls_failed", tostring(err))
	end
end

-- ============ Events and registration ============

local function onOutfitEvent(_, param)
	local fields = split(param)
	if fields[1] == "open" then
		session = loadSession(fields[2] or "")
		baseline = nil
		baselineObject = nil
		emit("open", "token=" .. tostring(fields[2]) .. ", loaded=" .. tostring(session ~= nil))
	elseif fields[1] == "close" then
		session = nil
		baseline = nil
	elseif fields[1] == "remove" and fields[2] and fields[3] then
		local ok, removed = pcall(C.RemoveLoadout, "local", fields[2], fields[3])
		emit("removed", "id=" .. tostring(fields[3]) .. ", ok=" .. tostring(ok) .. ", removed=" .. tostring(removed))
	end
end

local function register()
	local menu = (Helper and Helper.uix_shipConfigurationMenu)
	if not menu and Menus then
		for _, candidate in ipairs(Menus) do
			if candidate.name == "ShipConfigurationMenu" then menu = candidate end
		end
	end
	if not menu or not menu.registerCallback then return false end
	shipConfigurationMenu = menu
	if menu.sesLxlOutfitCallbacksVersion == VERSION then return true end
	menu.registerCallback("createTitleBar_on_create_controls", ModLua.createTitleBar_on_create_controls, "ship_equipment_salvaging_lxl_outfit_controls")
	menu.registerCallback("getDataAndDisplay_on_assemble_possible_upgrades", ModLua.getDataAndDisplay_on_assemble_possible_upgrades, "ship_equipment_salvaging_lxl_outfit_wares")
	menu.registerCallback("displaySlots_on_create_upgrade_button", ModLua.displaySlots_on_create_upgrade_button, "ship_equipment_salvaging_lxl_outfit_equipment")
	menu.sesLxlOutfitCallbacksVersion = VERSION
	return true
end

local function init()
	if RegisterEvent then
		pcall(RegisterEvent, "SES.LXL.Outfit", onOutfitEvent)
	end
	register()
	if Register_OnLoad_Init then
		Register_OnLoad_Init(function() register() end, "SES L/XL outfitting planner callbacks")
	end
	if Helper and Helper.addDelayedOneTimeCallbackOnUpdate and getElapsedTime then
		Helper.addDelayedOneTimeCallbackOnUpdate(function() register() end, true, getElapsedTime() + 3)
	end
end

init()
