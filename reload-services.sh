#!/usr/bin/env bash
set -euo pipefail

echo "Reloading i3-wallpaper systemd units"

systemctl --user daemon-reload
systemctl --user restart i3-wallpaper.timer
systemctl --user start i3-wallpaper.service

echo "Reload complete"

