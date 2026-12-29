# nier-shell

**English** | [Русский](README.ru.md)

A NieR: Automata-style shell for Hyprland: HUD, notifications, launcher, media player, lock screen, wallpaper manager, and power menu. Built with Quickshell; the Hyprland session is configured in Lua.

[![HUD](screenshots/hud.png)](screenshots/hud.png)

## What's inside

- `shell/` — the shell itself (QML, shaders)
- `session/hyprland.lua` — session config (Hyprland 0.57.2)
- `plugin/` — the `nierbars` plugin (window title bars with cut corners, a patch on top of hyprbars)
- `install.sh`, `build.sh`, `hypr/run-nested.sh` — installation, shader build and nested session launcher

See [hotkeys.md](hotkeys.md) for the full list of keybindings.

## Dependencies

Hyprland 0.57.2, Quickshell 0.3.2, `glib2` (gdbus), `systemd`, `qt6-shadertools` (qsb), `cliphist`, `wl-clipboard`, `brightnessctl`, NetworkManager (`nmcli`), PipeWire.

## Installation

```
git clone <repo> && cd nier-shell
bash install.sh
```

The window plugin is built separately (`bash build-nierbars.sh`); see `plugin/README.md` for details. The compiled `.so` is tied to the Hyprland version, so it is not included in the repository.

The optional background images `shell/assets/nier-art-bg.png` and `shell/assets/nier-art-blur.png` are local files excluded from Git.

## Settings

Options live in `shell/Theme.qml`. Lock mode on sleep, `lockWhen`:

- `"after"` (default) shows a cover before sleep and requests a session lock on resume. The cover alone cannot secure a session.
- `"before"` requests a session lock before sleep and waits up to three seconds for compositor confirmation.

## Known issues

<!-- TODO: the "Known issues" section was empty in the version I could see; paste the original content here -->
