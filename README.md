# Ship Equipment Salvaging

**Author:** Alakeram  
**Game:** X4: Foundations 9.00  
**Release:** v5.11<br>
**Scope:** S/M salvage, drone wreck deconstruction of any size, L/XL crafting, refits on any ship, persistent inventory, and Black Market trading

**Public release notes:** [PUBLIC_RELEASE_CHANGELOG.md](PUBLIC_RELEASE_CHANGELOG.md)

Ship Equipment Salvaging adds a close-range EVA salvage and refit loop to X4.
Strip working equipment from eligible ships, keep the exact recovered parts in
a persistent inventory, weld them onto player-owned S/M ships, or trade them
through a dedicated Black Market parts network.

Shipyards call it theft. Scrappers call it recovery. The Black Market calls it
demand.

## What Changed in v5.11

- **Riptide Auto-Salvage for drone ships:** a large ship with building drones
  takes apart one wreck after another, any size. Set it as the default
  behaviour, or right-click empty space on the map.
- **Deconstruct Wreck** also works on station wrecks; Auto-Salvage takes large
  debris hulks too.
- Dedicated salvage ships like the Teuta send out their own building drones at
  L/XL wrecks.
- Fix: salvage ships no longer circle at wrecks next to stations, and large
  drone ships no longer fail L/XL wrecks with "Unable to reach destination".
- SES orders on the map sit under their own **SES Orders** heading.
- Double rows in the salvage inventory are merged; research progress messages
  show their numbers.

## What Changed in v5.10

- **French translation** by **dentlongues**.
- A regulator ship can salvage from or weld onto itself.
- Your own target ship holds in place during Salvage/Weld Equipment jobs.
- SES right-click rows sit in their own Ship Equipment Salvaging submenu and no
  longer show on order right-clicks. The hold order has a map icon.
- Weld planner tiles show the Mk; the Bonding Regulator reaches 50 m like the
  Beam Regulator.

## What Changed in v5.0

- **Deconstruct Wreck:** a ship with building drones takes wrecks of any size
  apart for materials, for Avarice Beam Catalysts. L/XL wrecks give no intact
  equipment.
- **L/XL research and crafting:** one research project per faction, fed by L/XL
  wreck deconstructions, then L and XL gear at a Crafting Bench.
- **Refit Equipment:** a ship with repair drones refits any of your ships, or
  itself, in the full planner: fill, empty or swap. No regulator or service crew.
  Removed parts return to the salvage inventory. Installs cost Avarice Bonding
  Catalysts, removals Avarice Beam Catalysts.
- The ship being refitted drops its orders and holds, as at a shipyard. Docked
  ships stay docked. Modded parts are locked.
- Destroyed ships can drop catalysts. A GalNet article announces the change.

## What Changed in v4.11

- Fix: the Paranid and Teladi M shield generators that only fit L/XL ships
  were part of the Paranid/Teladi S/M Systems I and II research and could
  appear at the Black Market. They are now excluded like every other faction's
  L/XL-only parts.
- Three Remote Service messages show "item(s)" correctly again.
## What Changed in v4.10

- **Salvage Equipment / Weld Equipment:** order a ship with service crew to
  salvage from, or weld saved parts onto, an S/M ship. Right-click the target
  with the ship selected; the normal planner opens and confirming queues the
  order. The pilot must carry the matching Avarice regulator.
- Hand regulators to pilots (pilot conversation More... > More..., or the
  ship's right-click menu while you are with the ship); no more one-of-each
  limit; the Black Market stocks 1-3 per restock.
- "Hand me your inventory" and HQ deposits leave the regulators with the pilot.
- When visible, a crew member flies over in a spacesuit to do the work.
- AI salvage skips drone and laser-tower wrecks and gives up a stuck wreck
  after 60 seconds.

## What Changed in v4.01

- Hotfix: salvage ships with only Riptide Salvage Turrets now fly to the wreck
  instead of sitting still (the game reported an invalid weapon range).
  Reported by CombreKon.
- Riptide Auto-Salvage no longer requires an area; without one it works the
  ship's current sector.

## What Changed in v4.0

A major update; full details in
[PUBLIC_RELEASE_CHANGELOG.md](PUBLIC_RELEASE_CHANGELOG.md).

- **Wreck salvaging (S/M):** new Riptide Salvage Laser S/M and Riptide Salvage
  Turret M cut unclaimed S/M wrecks for salvage materials, from your own ship
  or through the new Salvage Wreck, Riptide Auto-Salvage and Riptide Salvage in
  Area orders.
- **Crafting:** fabricate weapons, turrets, shields, engines and thrusters at a
  Crafting Bench, based on the maker faction.
- **Research:** 48 faction components, schematics and 21 HQ "S/M Systems"
  projects unlock fabrication from Mk1 to Mk3.
- **Requested fix:** the Avarice regulators now work for players who own the
  Personal Blaster; it's swapped for the Hand Laser while a regulator mode is
  on.
- **Balance:** Terran equipment is rarer to extract; Black Market stock is
  smaller with rare Terran imports.
- Planner fixes and stat tooltips, and a compact welding results notification.
- Requires Kuertee UI Extensions 9.0.0.17 or newer.

## What Changed in v3.78

- Reduced the Shady Guy's lazy SES stock rotation from 3-5 in-game hours to a
  randomized 1-2 in-game hours when the conversation is visited.
- Added the same 1-2-hour lazy refresh to the four ordinary SES shop items:
  both Avarice regulators and both catalysts. Vanilla inventory, other mods'
  wares, and unrelated player-sold stock are left alone.
- Fixed that ordinary SES-item refresh failing when its conversation actor was
  unavailable to the injected cue.
- Made merged missile-launcher banks atomic in the native salvage and welding
  planners. A two-launcher bank now salvages or installs the exact fitted or
  missing quantity instead of accepting an unsafe single-launcher plan.
- Removed SES as a hard dependency for saves created or rewritten with v3.78.
  Existing installed vanilla/DLC equipment remains normal X4 equipment after
  SES is removed. See **Uninstallation** before disabling the mod.

## What Was Added in v3.74

- Added the authoritative extraction chance directly to every module card in
  the native salvage menu: Mk1/default 94%, Mk2 86%, Mk3 80%, and Mk4 64%.
- Kept salvage cards within X4's two-line layout, with the fitted module name
  on the first line and `Chance NN%` on the second.
- Removed the redundant installed-count receipt from salvage cards while
  leaving welding cards unchanged at `Saved: N`.
- Updated and validated the English and German card formats with matching
  placeholders and line breaks.

## What Was Added in v3.72

- Added a complete German translation covering all 191 SES text entries,
  including the native planners, inventory, Black Market, regulator feedback,
  results, and GalNet reports.
- Added the new GalNet announcement text introduced after v3.70 to both the
  English and German catalogs without changing gameplay behavior.
- Normalized and validated the contributed catalog against SES's X4 diff-file
  format, restored one missing text entry, and preserved every runtime format
  token and intentional line break.
- German translation contributed by **TheSylance**.

## What Was Fixed in v3.70

- Fixed saved weapons, shields, and turrets being rejected when older or
  user-provided saves stored their ware and macro identity in a different X4
  value shape.
- Fixed final installation rejecting equipment when the ship already had one
  or more copies of the exact same weapon, shield, or turret installed.
- Preserved exact compatibility, slot, post-install gain, inventory, and
  Bonding Catalyst safety checks.
- Live-tested save slot 2 without saving: the target installed both planned TER
  beam turrets from 2/4 to 4/4, and the complete plan finished 7/7 with zero
  skipped rows.

## What Was Fixed in v3.68

- Fixed the native salvage-results window displaying raw localization tokens
  instead of the result status and recovery reason.
- Resolved Mission Director text before passing stored values, result tables,
  and labels into Lua or native UI surfaces.
- Applied the same localization-boundary repair to operational gate messages,
  notifications, the tool-mode choice, Black Market labels, salvage
  confirmation, and result counters.
- Kept inventory accounting, catalysts, planner behavior, ship mutations, and
  existing translated catalog wording unchanged.

## What Was Added in v3.67

- Restored installed weapons, shields, engines, thrusters, and turrets to the
  native top-right Overview panel in the read-only salvage and welding menus.
- Added compact maker prefixes such as `ARG`, `BOR`, `PAR`, `SPL`, `TEL`, and
  `TER` to equipment captions without duplicating prefixes already supplied by
  X4.
- Kept equipment tiles inside their native two-line layout. The current v3.74
  presentation uses `Saved: N` for welding and `Chance NN%` for salvage.
- Restored literal extension name and description metadata so the Extensions
  menu no longer displays unresolved localization references.

## What Was Fixed in v3.64

- Fixed compatible saved weapons and shields being accepted by the planner but
  rejected during installation.
- Applied the same typed-macro and complete-category planning repair to
  turrets, preventing an empty-slot install from replacing an existing row.
- Kept inventory and Bonding Catalysts unchanged unless the requested item and
  total loadout both gain exactly the planned quantity.
- Added the production translation catalog and routed player-facing SES text
  through X4 text page `1171361`.
- Fixed formatted completion and confirmation text appearing as raw references
  such as `{1171361,625}` in the logbook.

## What Was Added in v3.61

The complete salvage and welding workflow now uses X4's native Ship
Configuration interface through Kuertee UI Extensions:

- Select weapons, shields, engines, thrusters, and turrets through native
  category and slot controls.
- Preview every accepted weld or salvage choice immediately on the 3D ship,
  Overview panel, category gauges, icons, and Ship Statistics.
- See live saved-stock quantities, catalyst costs, reservations, and remaining
  inventory while building a plan.
- Use one **Install Loadout** action to open the final detailed weld
  confirmation.
- Confirm salvage through X4's compact native question window, with a safe
  **Back to Plan** option.
- Prevent incompatible equipment, missile/gun slot mismatches, duplicate stock
  reservations, occupied-slot replacement, and over-capacity plans before
  mutation.
- Process confirmed work for one second per planned item, with a three-second
  minimum and fifteen-second maximum. You can move normally, but must remain in
  EVA and within 100 m until the operation completes.
- Block either regulator while a confirmed weld or salvage operation is still
  running.
- Receive clear HUD feedback for range, ownership, active pilots, boarding,
  unsupported ships, invalid targets, missing tools, cooldowns, full equipment,
  and empty salvage targets.
- Receive weld-completion feedback with a list of successfully attached items.

The native planners are public and always enabled. They are no longer behind an
experimental setting.

## Core Features

- Salvage installed equipment from eligible S and M ships.
- Preserve exact equipment identity, including ware, macro, manufacturer,
  faction restrictions, size, and Mk tier.
- Store recovered parts in a persistent salvage inventory that survives
  save/load.
- Browse salvaged parts from the Player Information menu.
- Drop salvaged items into secure containers when needed.
- Build multi-item salvage and installation plans before committing anything.
- Use native Ship Configuration categories, slot tabs, filters, component
  previews, Overview changes, and statistics.
- Revalidate target state, range, inventory, catalysts, slot capacity, exact
  macros, and post-mutation counts before spending or crediting resources.
- Review successful and failed salvage results after extraction.
- In EVA or with a regulator ship, install only into empty, compatible slots on
  player-owned S/M ships.
- Refit any player-owned ship with repair drones: fill, empty or swap any slot
  or group.
- Deconstruct wrecks of any size with building drones, and craft L/XL equipment
  from L/XL research.
- Recover and install these production equipment categories:
  - weapons;
  - shield generators;
  - engines;
  - thrusters;
  - turrets.
- Use illegal Avarice regulator tools and consumable catalysts from Black
  Market contacts.
- Unlock a dedicated salvaged-parts shop after the first successful recovery
  and delayed GalNet report.
- Sell recovered parts, buy back previously sold equipment, and purchase
  rotating official S/M equipment stock.
- Preserve player-sold quantities independently when generated dealer stock
  rotates.

## Salvage Workflow

1. Obtain the **Avarice Beam Regulator** and Beam Catalysts through the Black
   Market.
2. Approach an eligible S/M ship in your spacesuit.
3. Select the Beam Regulator mode and strike the hull with the EVA Hand Laser.
4. Use the native Ship Configuration screen to choose installed equipment for
   removal.
5. Watch the model, Overview, gauges, statistics, catalyst total, and pending
   plan update with each click.
6. Select **Complete Salvage**, review the compact confirmation, and begin the
   operation.
7. Remain in EVA and within 100 m during the dynamic three-to-fifteen-second
   work phase.
8. Review the results and recovered inventory after the verified mutation
   scheduler finishes.

## Welding Workflow

1. Obtain the **Avarice Bonding Regulator** and Bonding Catalysts.
2. Approach a player-owned S/M ship in your spacesuit.
3. Select the Bonding Regulator mode and strike the hull with the EVA Hand
   Laser.
4. Choose compatible salvaged equipment through the native slot and category
   controls. Occupied slots cannot be replaced; salvage the installed component
   first.
5. Preview each accepted component immediately and monitor saved stock and
   catalyst costs.
6. Select **Install Loadout**, review the detailed Apply Plan window, and
   confirm.
7. Remain in EVA and within 100 m until the dynamic work phase completes.
8. Receive a completion notice and installed-item list after exact ship,
   inventory, and catalyst changes are verified.

## Eligible Targets and Safety Rules

Salvage supports eligible S/M ships that are:

- abandoned or ownerless;
- player-owned;
- not wrecks or construction frames;
- not involved in an active boarding operation;
- within regulator range while the player is in EVA.

Welding is limited to player-owned S/M ships. Active faction ships and occupied
foreign ships are not free loot: ownership, pilot, boarding, range, and target
state are checked when the tool is fired and again before mutation.

Leaving EVA, changing sector, losing the target, or drifting beyond 100 m
during confirmed work cancels the operation before equipment or catalysts are
changed.

## Balance and Economy

- Regulators and catalysts are illegal Black Market goods.
- Salvage consumes Beam Catalysts; installation consumes Bonding Catalysts.
- Extraction success depends on equipment grade:
  - Mk1: 94%;
  - Mk2: 86%;
  - Mk3: 80%;
  - Mk4: 64%.
- A failed extraction can still strip the source component without producing a
  usable recovered part.
- Black Market sales pay 60% of average ware value.
- Dealer purchases and buybacks cost 120% of average ware value.
- Each eligible contact carries 4-10 generated equipment rows that refresh
  every 1-2 in-game hours when the contact is revisited after the timer expires.
- SES regulators and catalysts in ordinary Shady Guy inventory reroll on the
  same 1-2 hour lazy schedule; non-SES inventory is left untouched.
- Player-sold buyback quantities persist independently of generated-stock
  rotation.

## Requirements

- **X4: Foundations 9.00**

### Nexus IDs

| Requirement | Nexus ID |
| --- | ---: |
| [Kuertee UI Extensions and HUD v9.0.0.17+](https://www.nexusmods.com/x4foundations/mods/552) | 552 |
| [SirNukes Mod Support APIs / Simple Menu API](https://www.nexusmods.com/x4foundations/mods/503) | 503 |
| [Options Helper 1.10+](https://www.nexusmods.com/x4foundations/mods/2089) | 2089 |

### Workshop

| Requirement | Workshop ID |
| --- | ---: |
| [Kuertee UI Extensions and HUD v9.0.0.17+](https://steamcommunity.com/sharedfiles/filedetails/?id=3477279743) | 3477279743 |
| [SirNukes Mod Support APIs / Simple Menu API](https://steamcommunity.com/sharedfiles/filedetails/?id=2042901274) | 2042901274 |
| [Options Helper 1.10+](https://steamcommunity.com/sharedfiles/filedetails/?id=3715253556) | 3715253556 |

Install only one copy of each requirement. Nexus IDs identify the download
pages; X4 checks the installed extension manifests. The manual/Nexus SES
package checks Kuertee's native `kuerteeUIExtensionsAndHUD` ID; the
[Steam SES package](https://steamcommunity.com/sharedfiles/filedetails/?id=3788123925)
checks the verified Workshop `ws_3477279743` ID. Mod Support APIs and Options
Helper use their Workshop IDs in both distribution channels. X4 manifest
dependencies are cumulative and cannot express an either/or relationship, so
the two SES packages keep channel-specific manifests rather than weakening the
UI dependency to optional.

Kuertee UI Extensions **9.0.0.17 or newer** is needed for the Crafting menu
Fabrication tab and the per-turret Salvage Laser mode. With an older version,
Fabrication falls back to the Salvage Inventory and works while you're at a
Crafting Bench.

SirNukes support APIs remain a manifest requirement for support/options and
compatibility paths; the public salvage and welding planners themselves use
the native Ship Configuration UI.

## Installation

1. Install and enable every requirement listed above.
2. Extract the release archive into the X4 `extensions` directory.

3. Confirm the final path is:
   `X4 Foundations/extensions/ship_equipment_salvaging/content.xml`
4. Enable **Ship Equipment Salvaging** in X4's Extensions menu.
5. Restart X4 when requested.

For a clean update, fully close X4 before replacing the existing
`ship_equipment_salvaging` folder. Keep Kuertee's Protected UI mode enabled.

## Uninstallation

SES v3.78 and later does not create a hard save-game dependency. For an
existing save that previously used an older SES version:

1. Update to v3.78 or later and start X4 with SES still enabled.
2. Load the save and create a new manual save so X4 records the new
   save-independent manifest state.
3. Exit X4, then disable or remove SES before loading that new save.

Salvaged vanilla or DLC equipment already installed on ships remains ordinary
X4 equipment. SES regulators and catalysts are unavailable without their ware
definitions. The salvage ledger, planner state, progression, and Black Market
stock belong to SES Mission Director state and should not be expected to survive
a save written while SES is absent.

If you may reinstall SES later, retain the last save made with SES enabled.
Reinstalling SES and loading that SES-enabled save should restore its salvage
inventory. Reinstalling after continuing from a save written without SES may
start with an empty salvage inventory.

## Compatibility and Scope

- Built as a proper X4 extension; no vanilla files are modified. Since v4.10
  two small additive patches keep the Avarice regulators with a pilot during
  "Hand me your inventory" (md/conversations.xml) and Deposit Inventory
  (aiscripts/order.trade.depositinventory.xml).
- SES-specific UI behavior remains inside the SES extension and consumes
  published Kuertee UIX callbacks.
- Kuertee UI Extensions itself is not patched by the release package.
- EVA salvage and Salvage Equipment work on S and M ships. L/XL ships are refitted
  by repair drones, and L/XL equipment comes from crafting.
- Detailed component condition remains future scope.
- Deployables, countermeasures, mines, satellites, probes, beacons, internal
  wares, restricted ship-specific equipment, and L/XL dealer equipment are not
  treated as normal recoverable S/M components.
- The extension stores SES state while active but does not mark the save as
  requiring SES as of v3.78. Keep a backup when first removing any gameplay mod.

## Translations

SES reserves X4 text page `1171361` and ships an English fallback catalog at
`t/0001.xml`. The included German translation uses `t/0001-l049.xml`, the
French translation `t/0001-l033.xml`.
Community translators can add another language file without editing gameplay
code.

See [TRANSLATING.md](TRANSLATING.md) for the file naming convention,
placeholder rules, validation requirements, and test checklist. Translation
files must preserve all text IDs and `%s`/`%d` format tokens.

## Troubleshooting

- **No planner opens:** verify all requirements are enabled, keep Protected UI
  enabled, and restart X4 after changing extension state.
- **The regulator reports it cannot reach the mounts:** move closer to the
  target.
- **Equipment slots are full:** salvage an installed component before welding a
  replacement.
- **No items left to salvage:** the target has no supported recoverable
  equipment remaining.
- **Work is interrupted:** remain in EVA, in the same sector, and within 100 m
  until the timer completes.

## Credits

- **Alakeram** - design and development.
- **TheSylance** - German translation.
- **dentlongues** - French translation.
- **Kuertee** and UI Extensions contributors - shared UI callback framework.
- **SirNukes** - Mod Support APIs.
- **JLPH / Options Helper contributors** - extension options framework.

## Short Storefront Description

Recover exact weapons, shields, engines, thrusters, and turrets from eligible
S/M ships, take wrecks of any size apart with building drones, craft L/XL gear,
refit any of your ships with repair drones through X4's native Ship Configuration
interface, or trade parts through a dedicated Black Market network.
