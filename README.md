# A3 JANTAC Mission Framework Tool

Ready-made playable units for the JANTAC (Olsen-based) mission framework, with each unit
locked to its gear script. Mission makers drop a composition into Eden and every slot already
has the right init, team color, lobby name and ACRE radio channel.

## How the page flows

The page opens on **Start** with three choices: *Make a new mission*, *Update a mission I have* and *Tools*.
A mission is made in six steps, shown across the top with a tick once each is ready:

1. **Type**: new mission or update, and COOP, TVT with 2 teams or TVT with 3 teams. The later steps follow it:
   the folder prefix (CO / TVT), the briefing mode (one briefing, or one per team) and how many platoons the
   Units step asks for. The COOP/TVT and Team 2 / Team 3 switches are hidden once a type is chosen.
2. **Folder**: mission name and map, which make the folder name (skipped when updating a mission).
3. **Settings**: mission info (`missionSettings.hpp`), teams and rules (`settings.sqf`, anti-ND), and for a new
   mission the date, time, weather and side relations (`mission.sqm`).
4. **Briefing**.
5. **Units**: a library platoon or *Build your own*, plus Team 2 / Team 3 for TVT.
6. **Build**: framework, the files to write, then download or write them.

The Loadout builder, Addon settings and *Compositions & slot order* are tools beside the steps. Old links such
as `#mission-settings` still work.

## For mission makers

Open the **JANTAC Unit Library** page:
https://deggery121.github.io/A3-JANTAC-Mission-Framework-Tool/

1. Pick a platoon package and how many squads you want under 1'0.
2. In Chrome or Edge, press **Install compositions…** and pick your Arma profile's
   `compositions` folder, then **Add loadout to a mission…** and pick your mission folder.
   The page copies the loadout and adds its line to `gear.sqf` (your other lines are kept;
   a changed loadout file is backed up as `.bak` first).
3. In any other browser, press **Download zip** and follow `INSTALL.txt` inside it.
4. In Eden open **Compositions → JANTAC Mission Framework** and place the package.
5. Eden sorts a group's units alphabetically when it places them, and the lobby shows that
   order. After your last save in Eden (with *Binarize the scenario file* unticked), press
   **Fix slot order in a mission…** (Chrome/Edge) or **Fix a mission.sqm file** on the Units tab.
   It puts every JANTAC group back in the standard order and keeps the old file as `mission.sqm.bak`.

**Install all compositions…** (Chrome/Edge) or **Download all compositions** puts every package
at every size, plus JANTAC SYSTEM, into your profile's `compositions` folder in one go.

The **Briefing** tab first asks whether the mission is **COOP** or **TVT**. COOP gives your side
one briefing; TVT gives each team its own (`case WEST/EAST/RESISTANCE` blocks, team 2's side is
picked on the tab), with the title, mission notes and CO tab shared. It builds `customization\briefing.sqf` from a form (situation, mission,
friendly and enemy forces, execution, support, command and signal, mission notes and an
optional CO-only tab). Friendly composition and radio channels fill in from the package you
picked. Tick **Include briefing.sqf** and it goes into the zip and into **Add to a mission…**,
replacing the mission's briefing (the old one is kept as `briefing.sqf.bak`).

The **Mission settings** tab builds `customization\missionSettings.hpp` the same way: loading
screen name and messages, the loading image (`images\janfulogo.paa` from the framework unless you add your own, which is copied into the mission's `images`
folder), game type and player limits. `maxPlayers` fills in from the package: player slots
plus the headless client.

The **Framework settings** tab builds `customization\settings.sqf`. It starts as the framework's
own default (BLUFOR, OPFOR and civilians as player teams, no time limit, view distance 2000/1200),
except that debug messages start off,
and only changes what you change: team names per side and whether players or AI play them,
respawn tickets per player team, time limit and message, view distances, debug messages, forced
terrain detail and the ACE cook-off switches. **Hide join/leave messages** (on by default) sets `FW_HideJoinMessages`; both frameworks'
`initPlayerLocal.sqf` filter "connecting / connected / disconnected" and "uses modified data file" out of chat while it is
true, and treat a missing setting as true, so the filter works without the framework. **Anti negligent discharge** sets the time (seconds) and
distance (metres) in `modules\anti_nd\settings.sqf`, written with settings.sqf (0 turns a check off). The old file is kept as `settings.sqf.bak`.

**Custom units** tab: build your own HQ and squads from every unit in the library, mixing
packages if you like. Start from a package or from empty, add slots from the list, reorder,
rename, set red/blue teams and duplicate squads. The page builds the Eden composition and adds
every loadout the design uses to `gear.sqf`.

**Get the framework**: tick it on the Units tab to get a complete mission, the stripped JANTAC
framework (`framework/`) plus the files it needs from this page: `gear.sqf` and the loadout
(from your units), `briefing.sqf` (Briefing tab), `missionSettings.hpp` (Mission settings tab) and
`settings.sqf` (Framework settings tab). While it's ticked the briefing and both settings files are
always included, and the download stays off until units are picked, the briefing has content, the
mission has a name and settings.sqf has at least one team. **Create mission folder…**
writes the framework into the new folder; existing files are never overwritten.

**My mission already has units**: pick this on the Units tab to use only the briefing and
mission settings. Enter your squad count, playable slots and CO unit class so the radios,
`maxPlayers` and CO tab come out right.

**Play as / Team 2 (TVT)**: any package can be placed as BLUFOR, OPFOR or INDFOR (**Play as** on its
card). The page rewrites the composition's sides and swaps each unit class for the same role on the other
side (`B_Soldier_TL_F` → `O_Soldier_TL_F` / `I_Soldier_TL_F`, table `CLASS_ROWS` in `site/template.html`), so
faces and voices follow the side while the gear script stays the same. **Add a Team 2 (TVT)** adds a second
package on another side: both compositions and loadouts go into the mission and the briefing turns to TVT.
Inside it, **Add a Team 3** makes a 3-way TVT: the third side (whichever of BLUFOR, OPFOR and INDFOR
is left) gets its own platoon, composition, loadout and briefing.

**Loadout builder** tab: turns Arma's own arsenal exports (ACE Arsenal **Export**, Virtual Arsenal
**Export**, or `copyToClipboard str getUnitLoadout player`) into a framework loadout `.sqf`, one role per
export, in the same layout as `CHIN.sqf`: header with every init line, `#define package`, shared
`SET_GROUP` blocks (uniform, IFAK, items; IFAK, items and medic supplies are editable) and a `case` per role. Optional: random uniform items (`FNC_AddItemRandom` lists) a long range radio per role, and per-role tools (entrenching tool, Maglite XL50, defusal kit, wirecutter, M152 firing device), NVGs (`CUP_NVG_PVS15_black`, replacing any night vision in the export) and binoculars (`Binocular`, on by default for SL, TL and PL), each its own `FNC_AddItem` line. Copy or download the file, then put it in
`customization\loadouts` and add its `#include` to `gear.sqf`.
The builder's roles also appear in the **Custom units** unit list as "My loadout", and **Make a platoon from
this loadout** builds an HQ + 1-4 squad design from them (Eden classes picked from the role codes). A custom
platoon using them takes the builder's loadout file into the mission like any library loadout. Builder
loadouts live in that browser only; send the file and design in to add them to the library.

**Addon settings** tab: JANFU's standard CBA addon options (ACE, ACRE2 and the rest) with **Copy all
settings** / **Copy forced only** buttons and the steps to import them in Eden (Settings → Addon Options →
MISSION → IMPORT). To update them, export from that tab in Eden and replace `addon_settings.txt`.

`mission_addon_settings.txt` is the smaller set a mission itself saves (205 settings, taken from
JANFU_Tactical_Training_2026, cardiac arrest time 3 minutes and forced). When a new mission is made with
**Put it in a mission folder**, the option **Include mission.sqm with the JANTAC addon settings** (on by
default) adds an empty, unbinarized `mission.sqm` with these settings already set; open it in Eden with
Scenario → Open. With **Put the units in it** (on by default) the platoon, Team 2 / Team 3 and JANTAC SYSTEM are
written into that `mission.sqm` in the layer *JANTAC units - move into position*, already in slot order. The web page
can't know the ground height, so they start at height 0 (under the ground on most maps) near where the Eden camera
opens; select the layer and drag it to the start position. The Mission folder tab sets that mission's date, time of day (with presets from dawn to night),
weather (Clear, Fair, Cloudy, Overcast, Rain, Stormy, Foggy) and whether Independent is friendly to BLUFOR, OPFOR, both or
neither. "Get the framework" on its own, with or without addons, never adds a `mission.sqm`, and
an existing `mission.sqm` is never replaced. **Copy mission settings** on the Addon settings tab copies
the same list.

Radio channels follow the squad count: squad 1'N is on PRC-343 channel N and the HQ (1'0) is
always on the channel after the last squad.

## For maintainers

Everything is built from one Eden mission: `master/UnitLibrary.VR`.

```
master/UnitLibrary.VR/
  mission.sqm                      one Eden layer per package
  customization/gear.sqf           includes every loadout
  customization/loadouts/*.sqf     gear scripts, role names as written by their authors
packages.json                      display name, loadout file and required addons per prefix
framework/JANTAC_FrameWork_vX/     stripped framework for "Get the framework" (no gear.sqf, loadouts,
                                   briefing.sqf or missionSettings.hpp; the page makes those)
maps.json                          maps offered in the Mission folder tab: world name + in-game name
tools/check_master.py              rules every push must pass
tools/build_compositions.py        builds HQ + 1..N squad compositions per package
tools/build_site.py                bakes the library into the web page (site/template.html)
```

Edit the master in Eden (save **unbinarized**), then push. GitHub runs the checker and,
if it passes, builds the compositions and redeploys the web page. Tag a commit `v1.0`,
`v1.1`, ... to also publish the zips as a release.

One-time setup: in the repo's **Settings → Pages**, set **Source** to **GitHub Actions**.

Run locally:

```
python tools/check_master.py
python tools/build_compositions.py      # output in build/compositions
python tools/build_site.py              # output in build/site/index.html
```

### Rules the checker enforces

- Layer name `PREFIX_ | LOADOUT | HQ + N squads`; one layer per prefix; plus the
  `Headless client + respawn` layer.
- Every loadout file has exactly one, unique `#define package` and is included in `gear.sqf`.
- Unit init is exactly `[this, "PREFIX_ROLE"] call FNC_GearScript;` optionally followed by
  `[this, "RED"|"BLUE"|"GREEN"] call FNC_Autocolor;`, and the role exists in the loadout.
- Medics (`MD`) are GREEN; `SL`/`PL` roles have no color; GREEN is only for medics.
- Each group has one leader tagged `@1'N`; HQ is 1'0; squads are 1'1..1'N with no gaps.
- Groups are in callsign order (1'0 first) and units in the standard slot order
  (`tools/slot_order.py`): leader, platoon sergeant (always right after the platoon leader), other command slots, red team (TL first), blue team (TL first),
  medics, then everyone else. A third fire team
  (e.g. the WW2 USMC squads) is YELLOW and comes after blue; import it with `normalize_layer.py ... --keep-yellow`.
  Medic roles are `MD` or `MED`. `tools/normalize_layer.py` sorts a new layer into this order.
- Every unit is playable, has an empty inventory, and carries only the ACRE radio
  setup attribute with PRC-343 on the right channel (squad N → N, HQ → squads + 1).

### Maps

The Mission folder tab names a mission `MissionName.WorldName`. Its map list is `maps.json`:
add `{"world": "VTF_Korsac", "name": "Korsac"}` entries for new maps. The world name is the part
after the dot in that map's mission folders. Maps not on the list can still be typed in.

### Sides

A package's side (BLUFOR, OPFOR or INDFOR) comes from its groups' side in the master mission
(`West`, `East` or `Independent`). The web page lists each package under its side, and the
briefing, custom designer and compositions follow it. Every group in a package must be on the
same side; the checker enforces this.

### Adding a package

1. Add the loadout file to `customization/loadouts/` and its `#include` to `gear.sqf`.
2. Build the platoon in the master mission on its own layer, following the rules above.
3. Add the prefix to `packages.json` with its `name`, `loadout`, `requiredAddons`, `by` (author)
   and a short `description` of the gear (shown under the package name on the page).
4. Push and check the build.

### Updating the framework

Replace the folder in `framework/` with the new version (named `JANTAC_FrameWork_v1.55` and so on;
the page uses the highest one). Leave out `customization\gear.sqf`, `customization\loadouts`,
`customization\briefing.sqf` and `customization\missionSettings.hpp`, and don't include a `mission.sqm`.

## Credits

- Built on the [Olsen Framework for Arma 3](https://github.com/dklollol/Olsen-Framework-Arma-3). Thanks to Olsen and its contributors.
- Loadouts: TCR units by Kelly; 1980s British (Winter) and PLA Naval Marines by Aiello; 1980s US Army, US Army Early 2000s, Early 2000s USMC (Des), Gulf War US Military and the other modern packages by Deggery.
- JANFU: https://www.janfu.work/
