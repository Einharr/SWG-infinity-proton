#!/usr/bin/env bash
set -euo pipefail

readonly BUILD_NAME="SWG-Proton-1-test1"
timestamp="$(date +%Y%m%d-%H%M%S)"

# Keep the runner recoverable instead of deleting it.
for STEAM_TOOL in \
  "$HOME/.steam/root/compatibilitytools.d/$BUILD_NAME" \
  "$HOME/.local/share/Steam/compatibilitytools.d/$BUILD_NAME" \
  "$HOME/.var/app/com.valvesoftware.Steam/data/Steam/compatibilitytools.d/$BUILD_NAME"
do
  if [ -d "$STEAM_TOOL" ]; then
    mv "$STEAM_TOOL" "$STEAM_TOOL.uninstalled-$timestamp"
  fi
done

echo "SWG-Proton was disabled without deleting its files."
echo "The Steam shortcut, prefix, launcher, WebView2, and game data were preserved."
echo "Steam configuration backups are under ~/.local/share/swg-infinity/backups/."
