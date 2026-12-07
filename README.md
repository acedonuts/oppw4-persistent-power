# Persistent Power

One Piece: Pirate Warriors 4.
Characters always use the (vanilla) versions of their moves normally available during Full-Force Burst or through their unique mechanics.

This mod does not include form changes (e.g., Gear 5 always active), always-active Logia (with an exception for one character), or FFB's increased attack speed.

## Requirements

- Steam version of OPPW4 (build `21009213`)
- [Glubus' patcher v0.2.1](https://github.com/Glubus/oppw4-patcher/releases/tag/v0.2.1)
- [OPPW4 modkit v0.6.0 or later](https://github.com/acedonuts/oppw4-modkit/releases/latest)

## Installation

1. In Steam, right-click OPPW4 and select Manage > Browse local files.
2. Install the patcher and modkit.
3. Remove `moveset_patcher` if installed.
4. Extract the `persistent_power` folder into the game's `mods` folder. Create the folder if it doesn't exist already.

Linux/Steam Deck launch options: `WINEDLLOVERRIDES="dinput8=n,b" %command%`

## Features

### FFB moves outside burst

The following characters can use the FFB versions of their moves at any time:

Bartolomeo, Bege, Buggy, Carrot, Crocodile, Hancock, Hawkins, Jinbe, Katakuri, Killer, Kin'emon, Kuzan (Aokiji), Law, Lucci (CP0), Nami (New World), Okiku, Rayleigh, Reiju, Roger, Shanks, Teach, Usopp (New World), Usopp (pre-timeskip), X. Drake and Z.

### Character changes

FFB = mechanic that's normally active during FFB (Crocodile's poison, Carrot's electro paws)
Meter = temporary mechanic that normally depends on an invisible/internal meter (Prime Garp's Haki state)
Charge = mechanic that normally depends on a charge count (Enel/Eneru), state (Oden), or other factor (Roger)

| Character | Change |
|---|---|
| Bartolomeo | FFB (taunt state always active) |
| Bege | FFB (spawns soldiers on certain moves) |
| Big Mom | Meter (soul count) |
| Buggy | FFB (detached arms last longer) |
| Carrot | FFB (attacks inflict electro status), Status (paralysis) |
| Crocodile | FFB (hook attacks poison) |
| Eneru | Charge (lightning) |
| Garp | Meter (Conqueror's Haki state always active) |
| Hancock | FFB (string attacks inflict petrification) |
| Hawkins | FFB ("luck-based" attacks trigger effects more reliably) |
| Ivankov | Meter (wink attacks powered up, head-size level) |
| Jinbe | FFB (prevents him from flinching) |
| Katakuri | FFB (donuts always active) |
| Killer | FFB (increased attack range) |
| Kin'emon | FFB (additional fire pools), Charge (C1's Technique-type followup always uses largest fire) |
| King | Meter (Lunarian flame is ignited, raises defense) |
| Koby (Film: Red) | Meter (stronger attacks from summoned Marines) |
| Kuzan (Aokiji) | FFB (attacks inflict freeze easier) |
| Law | FFB (larger Room) |
| Lucci (CP0) | FFB (air attacks are empowered; "awakened" version of attacks) |
| Mihawk | Charge (attacks faster and his moves significantly change) |
| Nami (New World) | FFB (all string attacks spawn the clouds from Weather Egg) |
| Oden | Charge (Haki effect always active) |
| Okiku | FFB (triple charge attack repeat always available; still have to press on time) |
| Rayleigh | FFB (greatly empowered attacks) |
| Reiju | FFB (enhanced air combos), Charge (poison level; more projectiles) |
| Roger | FFB (Haki string attacks), Charge (full-power charge attacks without the "hold the button" mechanic) |
| Shanks | FFB (strengthened attacks), Charge (Haki level; Haki charge state always active) |
| Shanks (Film: Red) | Charge (Haki charge state always active) |
| Smoothie | Charge (water-enhanced attacks) |
| Teach | FFB (logia state always active; he takes damage but darkness effect) |
| Usopp (New World) | FFB (more Pop Greens spawn after charge attacks) |
| Usopp (pre-timeskip) | FFB (attacks inflict oil status, spawns oil puddles as he moves) |
| X. Drake | FFB (strengthens attacks) |
| Z | FFB, Charge (weapon always charged) |

## Configuration

Edit `mods/persistent_power/settings.toml` and restart the game. Missing or invalid settings use their defaults.

Accepted toggle values: `true`/`false`, `on`/`off` or `1`/`0`.

### Character toggles

All characters are enabled by default. Set a character's setting to off to disable the mod for that character (e.g. reiju = off).

Characters with both FFB and unique mechanic changes have separate _ffb and _empowered settings. Both are on by default.

### Power-up levels

Characters with multiple power-up levels start at the configured level and cannot drop below it.

| Setting                 | Range                           | Default |
| ----------------------- | ------------------------------- | ------- |
| `big_mom_level`         | 1 to 4 (1, 20, 40 or 80 souls)  | `4`     |
| `eneru_level`           | Lightning charge, 1 or 2        | `2`     |
| `ivankov_level`         | Face level, 1 to 3              | `3`     |
| `koby_film_red_level`   | Morale, 1 (partial) or 2 (full) | `2`     |
| `mihawk_level`          | Charge attack level, 1 or 2     | `2`     |
| `reiju_level`           | Poison meter, 1 or 2            | `2`     |
| `shanks_film_red_level` | Haki level, 1 or 2              | `2`     |

Level 1 also enables Film Red Shanks' haki N1.

Each level setting has an `_increase` toggle (e.g. `eneru_level_increase`), enabled by default.

- `on`: The character can build up to higher levels during gameplay and return to the configured level.
- `off`: The character stays at the configured level.

These toggles have no effect when the level is already set to its maximum.

### Presets

Presets are included in `mods/persistent_power/presets/`. Copy your preferred preset over `settings.toml` and restart the game.

- `all-on.toml`: Default settings
- `ffb-only.toml`: FFB moves only
- `empowered-only.toml`: Character power-ups only
- `all-off.toml`: All changes disabled

## Launch options

Steam launch options override `settings.toml` without modifying it.

- `reiju=off %command%` or `%command% reiju=off`
- `%command% persistent_power.reiju=off` (specific to this mod)
