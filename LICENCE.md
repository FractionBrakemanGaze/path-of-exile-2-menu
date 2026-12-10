# Path of Exile 2 Menu

Path of Exile 2 menu, 2026. What this page tracks: Loot Filter, Build Planner, Map Radar, Price Tracker, Flask Notes.

`path-of-exile-2` `pathofexile` `rpg` `gaming` `open-world` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki` `tutorial`

<p align="center"><a href="https://github.com/logqubwx020/path-of-exile-2-menu/releases/latest"><img alt="Open — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/logqubwx020/path-of-exile-2-menu/releases/latest">Releases</a> to download the latest pack. Archive password: <code>github</code>.
</p>

![Path of Exile 2 preview](preview.png)

*Preview · Path of Exile 2 · 2026*


> Path of Exile 2 on Windows, macOS and Linux, 2026. Community notes gathered on one page.

One link on the page: the Download button at the top. Mark kshn.

Scroll on for **Loot Filter**, **Build Planner**, **Map Radar**, **Price Tracker**, **Flask Notes**, the notes and the sample configs.


## Disclaimer

| | |
|---|---|
| Unofficial | The Path of Exile 2 notes are unofficial. The studio did not write it. |
| Text only | The folder holds a write-up and examples. There is no program to install. Mark dv98. |
| No accounts | The page does not ask for a password. Nothing on the page takes a payment. Mark 5w3g. |
| Rules | Read the rules of Path of Exile 2 before you use a note. The host site has rules of its own. |
| Examples | Numbers in the tables are samples. They are not a promise about the live game. Mark xanh. |


## Functions

Functions for Path of Exile 2: Loot Filter, Build Planner, Map Radar, Price Tracker, Flask Notes.

| Function | Note |
|---|---|
| **Loot Filter** | Filter rule notes for currency and uniques. |
| **Build Planner** | Gem and passive tree checklist. |
| **Map Radar** | Map and league-mechanic marks. |
| **Price Tracker** | Trade price notes for the league. |
| **Flask Notes** | Flask and charm setup for the build. |

<details>
<summary><strong>Loot Filter</strong></summary>

Filter rule notes for currency and uniques.

</details>

<details>
<summary><strong>Build Planner</strong></summary>

Gem and passive tree checklist.

</details>

<details>
<summary><strong>Map Radar</strong></summary>

Map and league-mechanic marks.

</details>

<details>
<summary><strong>Price Tracker</strong></summary>

Trade price notes for the league.

</details>

<details>
<summary><strong>Flask Notes</strong></summary>

Flask and charm setup for the build.

</details>

This page collects text notes and example settings for a Path of Exile 2 Menu, updated for 2026.

It is a reference for players who want to organize Loot Filter, Build Planner, Map Radar, Price Tracker and Flask Notes in one place.

Everything below is written guidance and sample configuration text only, suitable for reading on windows, macOS or linux.

## Loot Filter

The Loot Filter section of the Path of Exile 2 Menu describes how to sort drops by rarity, item level and socket count.

Example setting: a rule block that hides normal white items below item level 60 while highlighting currency stacks. Notes explain how to keep filter rules short so the Path of Exile 2 Menu stays readable.

## Build Planner

The Build Planner part of the Menu covers passive point order and gem links for Path of Exile 2 characters. Example setting: a leveling plan listing skill gems by act and a short note on when to respec.

The planner text stays separate from the Loot Filter notes so each Menu section is easy to scan on windows, macOS or linux.

## Map Radar

Map Radar notes in this Path of Exile 2 Menu describe layout reminders for waystones and atlas paths. Example setting: a checklist of map modifiers to avoid and a short list of preferred layouts.

The Map Radar section is text only and pairs with the Price Tracker when planning runs.

## Price Tracker

The Price Tracker section of the Menu records trade values for common Path of Exile 2 currency and gear bases. Example setting: a table of item names with a low and high value range plus a date stamp.

Keep the Price Tracker updated in 2026 so the Menu reflects current league pricing.

## Flask Notes

Flask Notes describe charm and flask setups for Path of Exile 2 boss fights and mapping. Example setting: a short list of flask suffixes with charge thresholds and a note on when to swap.

Like the Build Planner, Flask Notes live in their own paragraph so the Menu remains tidy across windows, macOS and linux.

## Keeping the Menu Updated in 2026

Review the Loot Filter and Price Tracker entries each league, then refresh the Build Planner and Flask Notes after balance changes. The Map Radar checklist should be revisited when atlas layouts shift.

This Path of Exile 2 Menu is documentation text only, updated for 2026, and works as a reading reference on windows, macOS and linux.

## How readers look up Path of Exile 2

The page stays on Path of Exile 2 even when the query is short.

- Path of Exile 2 guide
- Path of Exile 2 for Windows

What the words point at: Loot Filter, Build Planner, Map Radar, Price Tracker, Flask Notes.

## Code and configs

### Profile

```json
{
  "repo": "path-of-exile-2-menu",
  "build": "j5wr-4d26ad",
  "channel": "community",
  "game": "Path of Exile 2",
  "overlay": {
    "hotkey": "F8",
    "scale": 1.10,
    "opacity": 0.81,
    "tick_ms": 18
  },
  "modules": {
    "loot_filter": {"enabled": true, "weight": 9},
    "build_planner": {"enabled": true, "weight": 4},
    "map_radar": {"enabled": false, "weight": 3},
    "timing notes": {"enabled": true, "weight": 3},
    "pace notes": {"enabled": true, "weight": 8}
  },
  "local_api": "http://127.0.0.1:47082/status"
}
```

### Notes

```python
# configs/load_profile.py  — build j5wr-4d26ad
import json
from pathlib import Path

PROFILE = Path("configs") / "path-of-exile-2-menu.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"loot_filter", "build_planner", "map_radar"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Path of Exile 2 community", profile.get("build", "j5wr-4d26ad"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; path-of-exile-2-menu.ini  — do not commit local overrides
[overlay]
hotkey=F8
scale=1.10
opacity=0.81
tick_ms=18

[safety]
read_only=true
writes_game_files=false
client_version_pin=1.21.7

[notes]
build=j5wr-4d26ad
genre=arpg
```

### Layout

```text
path-of-exile-2-menu/
  LICENCE.md
  configs/
    path-of-exile-2-menu.json
    path-of-exile-2-menu.ini
  notes/
    fdd64-patch.txt
```

### Changelog

- `79da817` retune overlay tick — Pace notes
- `b4c7793` rename preset slots — Timing notes
- `3370fbf` rename preset slots — Pace notes
- `e70a7dd` rename preset slots — Timing notes
