#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "Будет установлено из: $ROOT"
read -r -p "Продолжить? [y/N] " ans
[[ "${ans:-}" =~ ^[yY]$ ]] || { echo "Отменено."; exit 1; }

for cmd in Hyprland start-hyprland hyprctl qs gdbus systemd-inhibit sudo; do
  command -v "$cmd" >/dev/null || { echo "Не найдена команда $cmd" >&2; exit 1; }
done
[[ -r "$ROOT/shell/password.conf" ]] || { echo "Нет файла shell/password.conf" >&2; exit 1; }
bash "$ROOT/build.sh"

for target in "$HOME/.config/quickshell/nier" "$HOME/.config/hypr/nier/hyprland.lua"; do
  if [[ -e "$target" && ! -L "$target" ]]; then
    echo "Сохраните существующий файл или каталог перед установкой: $target" >&2
    exit 1
  fi
done

mkdir -p "$HOME/.config/quickshell" "$HOME/.config/hypr/nier" "$HOME/.local/bin"
ln -sfnT "$ROOT/shell" "$HOME/.config/quickshell/nier"
ln -sfnT "$ROOT/session/hyprland.lua" "$HOME/.config/hypr/nier/hyprland.lua"

cat > "$HOME/.local/bin/nier-session <<EOS
#!/bin/sh
exec start-hyprland -- --config "$HOME/.config/hypr/nier/hyprland.lua"
EOS
chmod +x "$HOME/.local/bin/nier-session

sudo tee /usr/share/wayland-sessions/nier.desktop >/dev/null <<EOS
[Desktop Entry]
Name=NieR Shell
Comment=Hyprland + NieR:Automata shell
Exec=$HOME/.local/bin/nier-session
Type=Application
DesktopNames=Hyprland
EOS

echo "Готово. Выйди из сессии и выбери \"NieR Shell\" в SDDM."
