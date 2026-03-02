#!/bin/bash
set -e

PLUGIN_DIR="$HOME/Library/Application Support/org.yanex.marta/Plugins"
SOURCE="$(cd "$(dirname "$0")" && pwd)/git-browser.lua"
TARGET="$PLUGIN_DIR/git-browser.lua"

mkdir -p "$PLUGIN_DIR"

cp "$SOURCE" "$TARGET"
echo "Installed: $TARGET"
echo "Restart Marta to load the plugin."
