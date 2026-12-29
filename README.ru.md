# nier-shell

[English](README.md) | **Русский**

Shell для Hyprland в стиле NieR: Automata: HUD, уведомления, лаунчер, плеер, экран блокировки, менеджер обоев, меню питания. Сделан на Quickshell, сессия Hyprland настроена на Lua.

[![HUD](screenshots/hud.png)](screenshots/hud.png)

## Что внутри

- `shell/` — сам шелл (QML, шейдеры)
- `session/hyprland.lua` — конфиг сессии (Hyprland 0.57.2)
- `plugin/` — плагин `nierbars` (заголовки окон со срезанными углами, патч поверх hyprbars)
- `install.sh`, `build.sh`, `hypr/run-nested.sh` — установка, сборка шейдеров и запуск вложенной сессии

Полный список хоткеев: [hotkeys.ru.md](hotkeys.ru.md).

## Зависимости

Hyprland 0.57.2, Quickshell 0.3.2, `glib2` (gdbus), `systemd`, `qt6-shadertools` (qsb), `cliphist`, `wl-clipboard`, `brightnessctl`, NetworkManager (`nmcli`), PipeWire.

## Установка

```
git clone <repo> && cd nier-shell
bash install.sh
```

Плагин окон собирается отдельно (`bash build-nierbars.sh`), подробности в `plugin/README.md`. Собранный `.so` привязан к версии Hyprland, поэтому в репозитории его нет.

Необязательные фоновые изображения `shell/assets/nier-art-bg.png` и `shell/assets/nier-art-blur.png` хранятся локально и исключены из Git.

## Настройки

Опции лежат в `shell/Theme.qml`. Режим блокировки при сне, `lockWhen`:

- `"after"` (по умолчанию) показывает заглушку перед сном и запрашивает блокировку после пробуждения. Сама заглушка не защищает сессию.
- `"before"` запрашивает блокировку до сна и ждёт подтверждения от композитора до трёх секунд.

## Известные проблемы

<!-- TODO: раздел был пустым в доступной мне версии; вставьте сюда оригинальное содержимое -->
