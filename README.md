# Antigravity Practical Setup

English | [繁體中文](README.zh-TW.md)

A small, **pinned** setup for Google Antigravity on Windows: two community plugins plus a settings preset.

This repository contains **none of the plugins' code**. The installer downloads each plugin from its author's own repository at an exact commit and stops if the commit hash does not match.

> **Read [RISKS.md](RISKS.md) before installing.**
> Agy Powertools shows its interface by injecting scripts into Antigravity through a local debugging port. Its maintainer says publicly that Terms of Service risk cannot be ruled out, and some users have reported account suspensions (the cause is unconfirmed). Do not use this on an account you cannot afford to lose.

## What is included

| Plugin | Author | Pinned version | What it does |
| :--- | :--- | :--- | :--- |
| [Agy Powertools](https://github.com/WhiteBr1ck/agy-powertools) | WhiteBr1ck | v2.19.20 | Interface additions: quota rings next to the input box, context and speed readouts, usage overview, compact layout |
| [agy-fast](https://github.com/INK-Q/agy-fast) | INK-Q | v0.3.4 | Batched search, multi-file edits and parallel checks, plus rules that reduce the number of model turns |

Both are MIT licensed. Exact commit hashes are in [versions.json](versions.json).

What they add to the model's context: agy-fast adds about 6.5 KB of rules and five always-loaded tools. Powertools adds one skill and a hook (its telemetry hook ships disabled).

Not included, and not switched on by the preset: Powertools' multi-account switching, auto-allow, request rewriting and its experimental AI features. They are off by default; keep them off.

## The settings preset

Applied only when you pass `-ApplyPreset`. Your current Powertools settings are backed up first. It changes 7 settings and nothing else:

| Setting | Value | Effect |
| :--- | :--- | :--- |
| `composerQuota` | on | Quota rings next to the input box |
| `composerQuotaWindow` | `both` | Show the 5-hour and the weekly ring |
| `overviewQuota` | on | Current quota in the right-hand overview |
| `turnMeta` | on | Per-turn time and token stats under each reply |
| `titlebarQuickPanel` | on | Quick-panel button in the title bar |
| `progressOrb` | off | Turns off the 3D particle ball in the task progress card |
| `overviewRange` | `week` | Usage overview uses the `week` range instead of the default quota-cycle range |

Language and currency are deliberately not part of the preset.

## Install (Windows, PowerShell)

You need Antigravity (started at least once), `git`, and Node.js 22.13 or newer.

```powershell
git clone https://github.com/Raymond5116/antigravity-practical-setup.git
cd antigravity-practical-setup

# 1. Check the pinned commits. Installs nothing.
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -VerifyOnly

# 2. Install, and apply the preset
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1 -ApplyPreset
```

Then close Antigravity completely and open it again from the Start menu shortcut. The Powertools installer adds a debugging flag to that shortcut.

Options: `-SkipPowertools`, `-SkipFast`. Read `install.ps1` before you run it; it is short.

macOS and Linux are not supported by this installer and have not been tested.

## Uninstall

- Agy Powertools: run `%USERPROFILE%\.gemini\config\plugins\agy-powertools\uninstall.ps1` with PowerShell. It restores the shortcuts it changed.
- agy-fast: `agy plugin uninstall agy-fast`. If it says the plugin is in use, close Antigravity and retry.

## What was checked

See [versions.json](versions.json) for the scope per component. In short: Powertools v2.19.19 was reviewed file by file and the v2.19.19 to v2.19.20 changes were keyword-scanned; agy-fast's installer, hooks, MCP config, rules and bundles were keyword-scanned. This is not a security guarantee. Review the author's changes yourself before you move the pinned versions.

## License

MIT, see [LICENSE](LICENSE). Credits are in [NOTICE.md](NOTICE.md). This project is not affiliated with Google.
