# Public Release Changelog

This is the authoritative player-facing changelog for Ship Equipment
Salvaging. Entries are added only for an explicitly approved public release,
patch, or hotfix. Internal development versions are compiled into one entry
under the final public version rather than listed individually.

## v5.11 - 2026-12-22

**Salvage pathing fixes, drone Auto-Salvage and station wrecks**

### New

- **Riptide Auto-Salvage for drone ships:** a large ship with building drones,
  such as a Teuta, can run Riptide Auto-Salvage as its default behaviour. It
  takes apart the nearest unclaimed wreck of any size that you have Avarice
  Beam Catalysts for, one after the other.
- **Riptide Auto-Salvage on the map:** with a salvage ship or drone ship
  selected, right-click empty space to start it around that spot.
- **Station wrecks and large debris:** Deconstruct Wreck also works on the
  wrecks of destroyed stations, and Riptide Auto-Salvage takes large debris
  hulks too. They pay Salvaged Metal and Functional Core Fragments like L or XL
  ship wrecks, but no graded salvage and no research progress.

### Improvements

- Dedicated salvage ships like the Teuta send out their own building drones
  while they deconstruct an L or XL wreck, and take them back in when done.
  Other ships with building drones work the same as before, but no longer show
  drones flying.
- SES orders on the map have their own **SES Orders** heading instead of a
  submenu under Custom Orders.

### Fixes

- Salvage ships no longer circle or fly off when a wreck is close to a station.
  They park on the open side of the wreck and give up after a few failed tries.
- Riptide Salvage in Area and Riptide Auto-Salvage go straight to the first
  wreck instead of flying to the exact centre of the area first.
- Large drone ships, such as builders, no longer give up on L/XL wrecks with
  "Unable to reach destination".
- Riptide Salvage in Area no longer shows when you right-click a station or a
  ship.
- The repair drone shown during a refit of an S/M ship appears at that ship
  instead of far away, and the work starts without the extra wait.
- The same part no longer shows up in two rows of the salvage inventory.
  Existing double rows are merged the first time you load a save.
- Two research progress messages show their numbers instead of "%d".

Some newer texts show in English in the German and French versions until their
translations follow.

## v5.10 - 2026-11-28

**French translation and Salvage/Weld Equipment improvements**

### New

- **French translation**, contributed by **dentlongues**. One newer line (the
  hold order's tooltip) shows in English until its translation follows.
- **Self-service:** a regulator ship can now salvage from, or weld onto,
  itself.

### Improvements

- Your own target ship holds in place during a Salvage Equipment or Weld
  Equipment job instead of flying off, like a drone refit. It drops its orders
  and gets its default order back when the work is done.
- SES right-click rows are grouped under their own **Ship Equipment Salvaging**
  submenu (in Custom Orders) and no longer appear when you right-click an order
  or other queue item.
- The hold order a target gets during refits and equipment jobs has a proper
  map icon.
- Saved part tiles in the weld planners show the Mk ("Mk1 | Saved: 3").
- The Avarice Bonding Regulator has the same 50 m reach as the Beam Regulator;
  welds no longer fail with a range message between 25 and 50 m.

## v5.0 - 2026-11-06

**Drone ships: wrecks of any size, L/XL crafting, and refits on any ship**

### New: Deconstruct Wreck (building drones)

- Select a ship carrying building drones and right-click a wreck of any size:
  **Deconstruct Wreck**. Several S/M wrecks are worked at once, an L or XL wreck
  alone. More drones work faster.
- Each wreck costs Avarice Beam Catalysts from your inventory when the work
  starts (S 1, M 2, L 6, XL 12). Materials go to the pilot's inventory.
- L/XL wrecks never give intact equipment: L/XL gear can only be crafted.

### New: L/XL research and crafting

- One L/XL Systems research project per faction, unlocked by that faction's S/M
  Systems II. It needs L/XL wrecks of that maker deconstructed (an XL counts
  twice).
- Finished research lets you craft L and XL weapons, turrets, shields, engines
  and thrusters at a Crafting Bench. L/XL gear is not sold, and the Black Market
  does not buy it.

### New: Refit Equipment (repair drones)

- Select a ship carrying repair drones and right-click one of your ships of any
  size, or the drone ship itself: **Refit Equipment**. No regulator or service
  crew is needed.
- The full planner opens: fill, empty or swap any slot or group. New parts come
  from your salvage inventory. Removed parts go back to it, with no extraction
  roll. Installs cost Avarice Bonding Catalysts and removals cost Avarice Beam
  Catalysts, per part: 1 on S ships, otherwise 2, or 6 for an L part and 12 for an
  XL part.
- More drones work faster: 10 seconds per catalyst with 20 drones, up to 30
  minutes.
- Like a ship at a shipyard, the ship being refitted drops its orders and holds
  position. It can't be cancelled once the work starts, and its default order
  resumes afterwards. A docked ship stays docked and keeps its orders.
- Parts with equipment mods are locked, as at a shipyard.
- If the plan can't be met when the work ends, the old equipment stays and nothing
  is spent.
- On L/XL ships you can watch the drone ship's repair drones at work. Those drones
  are busy until the job ends, even if you cancel it. On S/M ships one drone flies
  over instead.
- Ships carrying repair drones can also use Salvage Equipment on S/M ships without
  a regulator or service crew. Regulator ships keep Salvage Equipment and Weld
  Equipment as before, and so does EVA work.
- A regulator ship can now salvage from or weld onto itself: select it and
  right-click it.
- Salvage Equipment and Weld Equipment on one of your own ships now hold that ship
  in place until the job is done, as refits do. Before, a target that kept flying
  could leave the crew member's spacesuit behind.

### Also new

- Destroyed ships can now drop catalysts.
- A GalNet article announces the change once per save.

### Notes

- New texts are in English in the German translation until the translator
  updates them.

## v4.11 - 2026-10-23

**Fix: Paranid and Teladi capital-ship shields**

- The Paranid and Teladi M shield generators that only fit L/XL ships (the
  hittable "standard" mounts, Mk1 and Mk2) were mistakenly part of the Paranid
  and Teladi S/M Systems I and II research and could show up as Black Market
  stock. They are now excluded like every other faction's L/XL-only parts and
  are tagged "(L/XL-Class)" in the Salvage Inventory. Paranid and Teladi S/M
  Systems I and II need slightly fewer shield components and Salvaged Metal as
  a result.
- Three Remote Service messages lost the "(s)" in "item(s)"; they show it again.
## v4.10 - 2026-10-18

**Remote salvage and welding by your ships' service crew**

### New: Salvage Equipment and Weld Equipment orders

- Select one of your ships on the map and right-click an S/M ship:
  **Salvage Equipment** (player-owned or abandoned ships) or **Weld
  Equipment** (your own ships). This opens the same Ship Configuration planner
  as EVA work. Confirming adds the order to the end of the ship's queue;
  closing the planner adds nothing.
- The ship needs **service crew**, and its pilot must carry the matching
  regulator (Avarice Beam Regulator for salvage, Avarice Bonding Regulator for
  welding). Without service crew the option is shown greyed out; without the
  regulator it is not shown.
- The ship flies to the target, works for the same 3-15 s as EVA work, and
  then salvages or welds the planned parts. Extraction chances, catalyst costs
  (from your inventory), components and grade salvage are the same as EVA work.
  You get a notification and a logbook entry instead of the results window.
- Cancelling the order before the work is done changes nothing.
- When you can see it, a crew member flies over in a spacesuit, waits out the
  work at the target and flies back aboard.

### Regulators for your pilots

- Hand a regulator to a pilot, or take regulators back:
  - from the pilot conversation: More... > More... > Hand Beam Regulator,
    Hand Bonding Regulator or Take Regulators from Pilot;
  - or from the ship's right-click menu on the map.
  Both work while you are aboard the ship, docked on it or docked at the same
  station or carrier.
- You can now carry any number of regulators (the one-of-each limit is gone).
- The Black Market stocks 1-3 of each regulator per restock (was 1).
- "Hand me your inventory" and "Deposit Inventory" at your HQ now leave the
  regulators with the pilot, so a service ship keeps its tools. Everything else
  is handed over as before.

### Fixes

- AI salvage no longer treats fighting drones and laser towers as salvageable
  ship wrecks. Riptide Auto-Salvage could get stuck on a laser-tower wreck.
- A Salvage Wreck order now gives up after 60 seconds without a salvage hit,
  so Auto-Salvage moves on instead of waiting forever.
- Xenon and Kha'ak S/M wrecks were checked and salvage normally.

### Notes

- New texts are in English in the German translation until the translator
  updates them.
- SES now adds small patches to the vanilla pilot conversation and the
  Deposit Inventory order (only to keep the regulators with the pilot).

## v4.01 - 2026-10-12

**Hotfix: salvage ships that never moved to the wreck**

- Fixed salvage ships with only Riptide Salvage Turrets (no forward salvage
  lasers) sitting still instead of flying to the wreck, most noticeable with
  Riptide Auto-Salvage in sectors with few wrecks. The game reported an
  invalid weapon range for these ships (about 3.4 × 10³⁸ m), so the ship
  thought it was already in range. Salvage orders now use the actual firing
  range of the fitted salvage gear (3 km for the Salvage Laser S and Salvage
  Turret M, 4 km for the Salvage Laser M). Reported by CombreKon, who also
  supplied a workaround.
- Fixed Riptide Auto-Salvage requiring an area. The area is optional again:
  without one, the ship works its current sector.

## v4.0 - 2026-10-11

**Wreck salvaging, crafting and research since public release v3.78**

At a glance: S/M wreck salvaging with new Riptide salvage gear, AI salvage
orders, faction-based crafting of weapons, turrets, shields, engines and
thrusters, a research path from Mk1 to Mk3, and 88 new items (48 faction
components, 21 schematics, 16 salvage materials and 3 salvage weapons and
turrets) plus 21 HQ research projects.

### Requirements

- **Kuertee UI Extensions and HUD 9.0.0.17 or newer** (was 9.0.0.9). It adds
  the hooks for the Crafting menu Fabrication tab and the per-turret Salvage
  Laser mode.
- Crafting fallback: with an older UI Extensions version, the Crafting menu
  has no Fabrication tab. Fabrication then stays in the Salvage Inventory and
  works while you're at a Crafting Bench.

### Translations

- German: not all new texts are translated yet. Untranslated lines show in
  English; the translations follow in a later update.

### Requested Fix: Personal Blaster

- The Avarice regulators now work for players who own the Personal Blaster.
  Before, the blaster replaced the Hand Laser on your suit and the SES Tool
  Mode options disappeared.
- Picking the Beam or Bonding Regulator now puts your blaster away and swaps
  the Hand Laser into your hand on the spot. Your position and oxygen are
  kept. Setting the tool mode back to Off swaps the blaster back in.
- A blaster you receive while a regulator mode is on (for example from a
  storyline) is put away automatically.
- If a swap can't happen right away (for example during a salvage or welding
  cycle), the Hand Laser is fitted on your next EVA instead and a message
  tells you so.
- Before uninstalling SES, set SES Tool Mode to Off so a stowed blaster is
  returned to you.

### Wreck Salvaging (S/M)

- New salvage gear: Riptide Salvage Laser S, Riptide Salvage Laser M and
  Riptide Salvage Turret M. They fit any S/M weapon or turret slot; a ship
  doesn't need to be a miner. Sold by the Black Market (one guaranteed row per
  restock) and, with Tides of Avarice, at Riptide Rakers wharfs. NPC ships
  never carry them.
- Cut unclaimed S/M ship wrecks for salvage materials. Each wreck holds a
  fixed amount; more salvage beams cut faster.
- Each salvage turret has a "Salvage Laser" entry in its own mode dropdown (Turret
  Behaviour). The "All" row switches only salvage turrets. Ordinary mining
  turrets and lasers can't cut wrecks.
- New "Salvage Wreck" order: select ships with salvage gear, right-click an
  S/M wreck. The ship closes in, cuts the wreck and keeps the materials in
  its pilot's inventory. Ships whose turrets can't reach the wreck reposition
  on their own.
- New "Riptide Auto-Salvage" default behaviour: the ship works through the
  unclaimed S/M wrecks in its sector, or in an area you pick with a radius,
  skipping wrecks another of your salvage ships is working. It shows greyed
  out for ships without salvage gear.
- New "Riptide Salvage in Area" order: select ships with salvage gear and
  right-click in space. They salvage every unclaimed S/M wreck within the
  radius, nearest first, then finish. The entry appears only when a selected
  ship carries salvage gear.
- Salvage ships keep cutting while you're in another sector.
- The Bonding Regulator can weld the Riptide salvage gear onto your ships.

### Salvage Materials and Fabrication

- Salvage now yields typed materials: Weapon, Turret, Shield, Engine and
  Thruster Grade Salvage, Salvaged Metal, five casings, four cores (Weapon,
  Turret AI, Shield Matrix, Drive Control) and Functional Core Fragments.
- Fabricate weapons, turrets, shields, engines and thrusters at a Crafting
  Bench, based on the maker faction. Costs are about 70 % of the item's
  value. Fabricated parts go to your SES salvage inventory for welding.
- The vanilla Crafting menu gains a "Fabrication" tab with the same amount
  slider as vanilla crafting.
- The salvage results window now lists the components and materials each
  salvaged part produced.

### Research: Mk1 to Mk3

- 48 faction components drop from EVA salvage, from ships you destroy, and
  (fewer) from derelicts.
- Tear down salvaged equipment into schematics, then research "S/M Systems"
  at your HQ for Argon, Boron, Paranid, Split, Teladi, Terran and the
  Commonwealth, Mk1 to Mk3 (21 projects). Deliver the components to Boso Ta to
  complete a project. DLC factions appear only with their DLC.
- Completed research unlocks fabrication patterns. Salvaging an item no
  longer teaches its pattern.

### Balance

- Terran equipment is rarer to extract from ships: 60 % of the normal chance
  (Mk1-Mk4: 56/51/48/38 % instead of 94/86/80/64 %).
- Black Market: 2-5 salvaged equipment rows, restocking every 2-4 in-game
  hours. Terran equipment appears only as a rare import at 250 % price.

### Options

- Wreck salvaging, fabrication and research are now always on. The
  Wreck Mining & Fabrication BETA switch is gone.
- "L/XL ship salvage (BETA)" is listed under Extension Options as a disabled
  placeholder for the next major update.


### Ship Configuration Planners

- Fixed salvage and welding plans being lost after opening the Encyclopedia
  from the planner and returning with Back. The plan and its editability are
  now kept while you browse, and are still discarded normally when you leave
  the planner.
- Added equipment stat tooltips to SES's selected-part and pending-part rows
  for weapons, turrets, shields, engines and thrusters. Engine and thruster
  values reflect the target ship's loadout. Native equipment tiles keep their
  usual information panel.

### Welding Results

- Shortened the welding results notification to a three-line summary so it no
  longer overflows after large multi-part installs. The full list of installed
  equipment is still recorded in the logbook (English and German).

## v3.78 - 2026-08-22

**Stock rotation, paired launcher safety, and optional save dependency since
public release v3.74**

### Shady Guy SES Stock

- Reduced generated salvaged-component rotation from a randomized 3-5
  in-game hours to 1-2 in-game hours.
- Added a separate 1-2-hour lazy refresh for both Avarice regulators and both
  catalysts in the Shady Guy's ordinary inventory.
- Limited the ordinary refresh to those four SES items. Vanilla inventory,
  other mods' wares, and unrelated player-sold stock remain untouched.
- Fixed the ordinary SES-item refresh failing because its injected cue could
  not access the active conversation actor and ware list.

### Paired Missile Launchers

- Made X4's merged missile-launcher banks atomic in both native planners.
- A complete two-slot bank now requires two saved launchers for welding and
  queues both fitted launchers for salvage.
- A partially filled bank uses only the exact fitted or missing launcher
  quantity, while ordinary weapons and other equipment retain their existing
  behavior.

### Save Independence and Removal

- Removed the hard save-game dependency on SES. New saves made with v3.78 can
  be loaded after the mod is disabled or uninstalled.
- Warning: continuing to play and saving without SES may cause the mod's
  salvage inventory, regulators, catalysts, progression, and Black Market
  state to be lost. Keep your last SES-enabled save if you may reinstall.
- Vanilla and DLC equipment already installed on ships remains ordinary X4
  equipment after SES is removed.

## v3.74 - 2026-08-10

**Native salvage chance presentation since public release v3.72**

### Salvage Module Chances

- Added each module's authoritative extraction chance directly to its native
  Ship Configuration salvage card before it is added to the pending plan.
- Displayed the existing grade-based chances used by the recovery transaction:
  Mk1/default 94%, Mk2 86%, Mk3 80%, and Mk4 64%.
- Kept every salvage card within X4's two-line layout: the fitted module name
  remains on the first line and `Chance NN%` occupies the second line.
- Removed the redundant installed-count receipt from salvage cards. Welding
  cards are unchanged and continue to show their live `Saved: N` inventory.

### Localization

- Updated the English and German salvage-card formats with matching
  placeholders and intentional line breaks.
- Restored the GitHub source copy of the German catalog after the earlier
  contribution merge contaminated its final section. The v3.74 source
  republishes the clean catalog with only the intended chance-label change.

## v3.72 - 2026-07-26

**Localization update since public release v3.70**

### German Localization

- Added a complete German translation for all 191 SES text entries, covering
  the native salvage and welding planners, saved-parts inventory, Black Market,
  regulator tools and feedback, confirmations, results, and GalNet reports.
- Credited **TheSylance** for the community translation contribution.
- Normalized the contributed file to SES's required X4 diff-catalog structure
  and restored the one text entry added after the translation was started.

### GalNet Localization

- Added five localized GalNet announcements introduced after v3.70, including
  the initial salvaging report and the later Black Market parts-network story.
- Kept the announcement timing, unlock conditions, inventory, economy, and
  equipment behavior unchanged.

### Verification

- Validated all 18 XML files and the extracted X4 9.00 Mission Director, diff,
  and UI addon schemas.
- Confirmed exact English/German parity across 191 IDs, with no missing,
  duplicate, unknown, placeholder, or intentional-line-break mismatches.
- Built v3.72 and verified the packaged catalog against the canonical source
  and deployed runtime.

## v3.70 - 2026-07-22

**Gamebreaking install hotfix since public release v3.68**

### Saved Equipment Identity

- Fixed valid saved weapons, shields, and turrets from older or user-provided
  saves being rejected before compatibility planning when their ware or macro
  identity was persisted as an X4 object instead of a text ID, or vice versa.
- Added one shared resolver that prefers the authoritative persisted ware,
  supports legacy ID fallbacks, and canonicalizes macro objects and macro-ID
  strings throughout dropdown publication, inventory checks, plan creation,
  and final apply validation.
- Kept existing inventory rows intact merely by opening the save.

### Existing Matching Equipment

- Fixed final installation rejecting a weapon, shield, or turret when the ship
  already had one or more copies of that exact equipment macro installed.
- Validated the selected equipment total as the existing count plus the
  requested item, matching X4's regenerated complete-category loadout.
- Preserved slot snapshots, exact plan shape, post-apply equipment gain,
  inventory debit, and Bonding Catalyst debit safeguards.

### Verification

- Validated all 17 XML files and the extracted X4 9.00 Mission Director, diff,
  and UI addon schemas.
- Live-tested save slot 2 without saving: both planned TER beam turrets
  installed from 2/4 to 4/4, the matching shield case succeeded, and the full
  loadout completed 7/7 items with zero skipped rows.
- Built and deployed v3.70 with synchronized manifest and loose-UI runtime
  markers.

## v3.68 - 2026-07-20

**Hotfix changes since public release v3.67**

### Localization Results and Messages

- Fixed the native salvage-results window displaying unresolved text-page
  references such as `{1171361,703}` and `{1171361,722}` instead of the
  localized result status and recovery reason.
- Resolved localized text through Mission Director `readtext` before storing
  it in variables, lists, and result tables passed to Lua or native UI.
- Applied the same repair to tool-gate feedback, direct notifications, the
  tool-mode choice, Black Market labels, salvage confirmation, result counts,
  statuses, and reasons.
- Preserved text-aware X4 ware and macro references, catalog wording, planner
  behavior, inventory accounting, catalysts, and ship mutation logic.

### Verification

- Validated all 17 XML files and the extracted X4 9.00 Mission Director, diff,
  and UI addon schemas.
- Built and deployed the v3.68 package with synchronized manifest and loose-UI
  runtime markers.

## v3.67 - 2026-07-18

**UI and localization fixes since public release v3.64**

### Native Equipment Presentation

- Restored the ship's installed weapons, shields, engines, thrusters, and
  turrets to X4's native top-right Overview panel in the SES salvage and
  welding menus.
- Preserved fitted equipment rows while rebuilding the read-only SES catalogue,
  preventing unchanged hardware categories from disappearing from Overview.
- Added compact maker prefixes such as `ARG`, `BOR`, `PAR`, `SPL`, `TEL`, and
  `TER` to equipment names, while avoiding duplicate prefixes when X4 already
  provides one.
- Kept native equipment tiles inside their intended two-line geometry by using
  X4's fitted first-line caption and reserving the second line for the live
  `Saved: N` or `Installed: N` receipt.

### Extensions Menu

- Restored literal extension name and description metadata because X4's
  Extensions menu displays those manifest fields directly instead of resolving
  text-page references.

### Verification

- Confirmed in game that the native Overview shows engines, thrusters, shield
  generators, weapons, turrets, software, and consumables together.
- Confirmed equipment slots use the expected compact faction-prefixed names and
  the Extensions menu displays the expected extension metadata.
- Validated all 17 XML files and the extracted X4 9.00 Mission Director, diff,
  and UI addon schemas.

## v3.64 - 2026-07-18

**Hotfix changes since public release v3.61**

### Compatible Equipment Installation

- Fixed compatible salvaged weapons and shields being accepted by the native
  planner but silently omitted by X4's authoritative loadout generation.
- Resolved persisted ware and macro ID strings to typed X4 objects at every
  preflight and apply boundary, and compare stable IDs instead of macro-object
  identity.
- Generate complete weapon, shield, and turret category plans containing the
  existing loadout plus the requested item, preventing an empty-slot install
  from replacing equipment already mounted in that category.
- Preserve the transaction safety gate: salvaged inventory and Bonding
  Catalysts are spent only after exact selected-item and total-loadout gains.

### Localization and UI Feedback

- Added the production English text catalog on X4 page `1171361` and the
  framework for community translations.
- Fixed formatted welding-completion, salvage-confirmation, and installed-item
  text appearing as unresolved references such as `{1171361,625}`.
- Resolve localized format templates through X4 `readtext` before substituting
  ship names, equipment names, quantities, and result lists.

### Verification

- Reproduced the reported failure with save slot 16 without overwriting it.
  A TER M Shield Generator Mk3 and SPL M Neutron Gatling Mk2 both installed,
  existing weapon and shield rows remained, inventory changed from one to zero
  for each item, and Bonding Catalysts changed from 20 to 16.
- Turrets use the same repaired category path. The test save had no stored
  turret for an independent mutation test, so turret coverage is schema-checked
  and shares the weapon/shield logic validated in game.

## v3.61 - 2026-07-15

**Changes since public release v3.13**

### Native Salvage and Welding

- Replaced the player-facing salvage and welding planners with X4's native Ship
  Configuration interface through Kuertee UI Extensions.
- Added native equipment categories, physical slot tabs, filters, component
  tiles, 3D ship presentation, Overview changes, category gauges, icons, and
  Ship Statistics previews.
- Added immediate per-click previews for accepted salvage removals and weld
  installations without mutating the ship until final confirmation.
- Added live saved-stock quantities, exact inventory reservations, catalyst
  totals, pending-plan summaries, Clear Plan controls, and remaining-count
  updates.
- Replaced the extra weld review stage with one **Install Loadout** action that
  opens the final detailed Apply Plan dialog.
- Replaced the salvage confirmation table with X4's compact native question
  window and a safe **Back to Plan** choice.

### Compatibility and Plan Safety

- Enforced exact native compatibility for weapons, launchers, shields,
  turrets, engines, and thrusters, including missile-only and conventional-gun
  slot restrictions.
- Corrected grouped weapon, shield, turret, and engine presentation so planned
  quantities match physical ship slots and displayed previews.
- Prevented duplicate inventory reservations, stock-one overbooking, stale
  preview acceptance, occupied-slot replacements, and plans beyond the ship's
  installed-plus-pending capacity.
- Corrected mounted-weapon classification so mines and other ammunition wares
  are not treated as installable ship weapons.
- Preserved Mission Director authority for target validation, inventory and
  catalyst spending, recovery credit, loadout mutation, and exact post-change
  verification.

### Work Phase and Feedback

- Added simulated salvage and welding work phases lasting one second per
  planned item, with a three-second minimum and fifteen-second maximum.
- Kept normal player movement during work while requiring the player to remain
  in EVA, in the same sector, and within 100 m until completion.
- Added safe cancellation before mutation if the player leaves range, changes
  sector, exits EVA, loses the target, or the target becomes invalid.
- Blocked both regulators while a confirmed work phase or verified mutation is
  already active.
- Added weld-completion notifications and an exact list of successfully
  attached components.
- Added lore-friendly HUD feedback for range, ownership, foreign pilots,
  boarding, unsupported ship sizes, wrecks, construction frames, invalid
  targets, missing tools, and active work.
- Added distinct terminal messages for fully equipped weld targets and stripped
  salvage targets: **Equipment slots are full.** and **No items left to
  salvage.**

### Reliability and Release Cleanup

- Moved work timing into Mission Director so closing a native menu cannot
  strand the regulator busy state or prevent final range validation.
- Added startup recovery for interrupted uncommitted work state without
  changing ship equipment, salvage inventory, or catalysts.
- Restricted development logbook diagnostics to the debug option while keeping
  intentional player-facing completion and shortage records.
- Graduated the complete native workflow from its experimental gate into the
  always-on public release path.
- Kept all SES-specific UI behavior inside the SES extension and consumed the
  published Kuertee callback surfaces without patching the installed UIX
  package.
