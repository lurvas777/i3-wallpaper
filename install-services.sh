#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"

BIN_DIR="$HOME/.local/bin"
UNIT_DIR="$HOME/.config/systemd/user"

mkdir -p "$BIN_DIR" "$UNIT_DIR"

echo "Installing i3-wallpaper from $REPO_ROOT"

# Stop anything already running (safe on updates)
systemctl --user stop i3-wallpaper.timer 2>/dev/null || true
systemctl --user stop i3-wallpaper.service 2>/dev/null || true

# Symlink files
ln -sf "$REPO_ROOT/i3-wallpaper"          "$BIN_DIR/i3-wallpaper"
ln -sf "$REPO_ROOT/i3-wallpaper.service" "$UNIT_DIR/i3-wallpaper.service"
ln -sf "$REPO_ROOT/i3-wallpaper.timer"   "$UNIT_DIR/i3-wallpaper.timer"

chmod +x "$REPO_ROOT/i3-wallpaper"

# Reload systemd user manager
systemctl --user daemon-reload

# Only enable and start the timer, as this will run the other serice at intervals
systemctl --user enable --now i3-wallpaper.timer

# Run once to set the wallpaper without having to wait for the timer first
systemctl --user start i3-wallpaper.service

echo "i3-wallpaper installed and activated"

