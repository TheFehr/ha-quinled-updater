# QuinLED Firmware Updater

[![Release](https://img.shields.io/github/v/release/TheFehr/ha-quinled-updater)](https://github.com/TheFehr/ha-quinled-updater/releases)

A small Home Assistant custom integration that adds a proper **Install** update
button for QuinLED boards running the [QuinLED-Firmware](https://github.com/intermittech/QuinLED-Firmware)
WLED fork.

## Why this exists

The core `wled` integration already gives every QuinLED board an `update`
entity — but it points at *vanilla* upstream WLED, which is the wrong
firmware for these boards. This integration adds a second, correct `update`
entity per device that flashes the matching asset from the QuinLED-Firmware
GitHub releases instead.

## Requirements

- The device must already be set up via HA's core **WLED** integration.

## What it does automatically

- Discovers every device attached to the `wled` integration on every refresh
  (default hourly) — add a new QuinLED board through the normal WLED
  integration flow and its update entity appears here with **no
  configuration needed**.
- Polls the QuinLED-Firmware GitHub releases for the latest version.
- On **Install**, resolves the correct release asset for that board, downloads
  it, uploads it to the device's OTA endpoint, and waits until the rebooted
  device reports the new version.

## Installation

[![Open this repository in HACS](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=TheFehr&repository=ha-quinled-updater&category=integration)

1. Click the button above, or in HACS open the "⋮" menu → **Custom
   repositories** and add `https://github.com/TheFehr/ha-quinled-updater` as an
   **Integration**.
2. Download "QuinLED Firmware Updater" and restart Home Assistant.
3. Add the integration:

[![Add the integration](https://my.home-assistant.io/badges/config_flow_start.svg)](https://my.home-assistant.io/redirect/config_flow_start/?domain=quinled_updater)

HACS then offers new versions as updates. What changed is listed on the
[releases page](https://github.com/TheFehr/ha-quinled-updater/releases).

## Where the update entity appears

Each board gets a second device entry with the same name, linked to the
original WLED device, and the update entity is on that one.

## Known boards

| Self-reported model | Release asset used |
|---|---|
| `Dig-Quad-V3` | `Dig-Quad-V3` (used as-is) |
| `An-Penta-Mini` | `An-Penta-Mini` (used as-is) |
| `Dig2Go-Audioreactive` | `Dig2Go-Audioreactive` (used as-is) |
| `Dig-Uno-Audioreactive` | `Dig-Uno-V3-AEplus` (legacy name, mapped) |
| `Dig-Quad-Audioreactive` | `Dig-Quad-V3` (legacy name, mapped) |

Most boards' self-reported model name matches a release asset name exactly
and need no special handling. A few older firmware builds report a legacy
name that no longer matches — those need a one-line entry in
`MODEL_ASSET_MAP` in
[`custom_components/quinled_updater/const.py`](custom_components/quinled_updater/const.py).

If a device's Install button fails with "No matching QuinLED-Firmware release
asset", the error message names the model it tried and lists every asset
actually available in the latest release — add a mapping entry for it and
reload the integration.

## Releases

Every merge to `main` is released automatically, with the version worked out
from the pull request title. Titles follow
[Conventional Commits](https://www.conventionalcommits.org/): `fix:`, `perf:`
and `revert:` release a patch, `feat:` a minor, and a `!` after the type
(`feat!:`) a major version. `docs:`, `test:`, `ci:` and `chore:` do not release.
The version in `manifest.json` is a placeholder; the release fills in the real one.

## License

MIT
