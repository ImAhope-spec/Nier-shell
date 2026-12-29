#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
bash "$root/build.sh"
export NIER_NESTED=1 NIER_SHELL="$root/shell"
exec Hyprland -c "$root/session/hyprland.lua"
