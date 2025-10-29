#!/usr/bin/env bash
set -euo pipefail

# small helper for logging to journal
log() { printf '%s\n' "$*" >&2; }

# Make sure we have a usable PATH (systemd user may have a minimal PATH)
# Keep any PATH already set, then prepend common locations
PATH="/home/${USER}/.local/bin:/usr/local/bin:/usr/bin:/bin:${PATH:-}"
export PATH

# Resolve required commands early and fail with an informative message
feh_cmd="$(command -v feh || true)"
fdfind_cmd="$(command -v fdfind || command -v fd || true)"
xset_cmd="$(command -v xset || true)"

if [[ -z "$feh_cmd" ]]; then
	log "feh not found in PATH ($PATH). Please install feh."
	exit 0
fi
if [[ -z "$fdfind_cmd" ]]; then
	log "fdfind/fd not found in PATH ($PATH). Please install fd/fdfind."
	exit 0
fi
if [[ -z "$xset_cmd" ]]; then
	log "xset not found in PATH ($PATH). Install x11-xserver-utils."
	exit 0
fi

# Wait briefly for X to be ready. Try up to N times then exit.
max_tries=6
try=0
while ! "$xset_cmd" q &>/dev/null; do
	((try++))
	if ((try >= max_tries)); then
		log "X not ready after ${max_tries} attempts, exiting without setting wallpaper."
		exit 0
	fi
	sleep 1
done

# NOTE: Change the paths to look for background pictures
wallpaper_dirs=("$HOME/Pictures/wallpapers")

# NOTE: Change formats (file endings) to look for
# fixed 'webp' typo
wallpaper_extensions=()
for ext in jpg jpeg png bmp gif webp; do
	wallpaper_extensions+=("-e" "$ext")
done

# Compose and run the find command safely
# fdfind supports multiple -e flags; pass them as an array
mapfile -t -O 0 results < <("$fdfind_cmd" "${wallpaper_extensions[@]}" . "${wallpaper_dirs[@]}" --hidden --no-ignore-vcs -0 2>/dev/null | tr '\0' '\n')

# If fdfind was invoked without -0 fallback (older fd versions), fallback to simple pipeline:
if [[ ${#results[@]} -eq 0 ]]; then
	# try without -0
	IFS=$'\n' read -r -d '' -a results < <(
		"$fdfind_cmd" "${wallpaper_extensions[@]}" . "${wallpaper_dirs[@]}" 2>/dev/null || true
		printf '\0'
	)
fi

if [[ ${#results[@]} -eq 0 ]]; then
	log "No wallpapers found in ${wallpaper_dirs[*]} using ${wallpaper_extensions[*]}."
	exit 0
fi

# Choose a random wallpaper
# results contains newline-separated paths; pick one
selected="$(printf '%s\n' "${results[@]}" | shuf -n 1)"

if [[ -z "$selected" ]]; then
	log "Failed to select a wallpaper (empty selection)."
	exit 0
fi

# Set wallpaper and log action
log "Setting wallpaper: $selected"
"$feh_cmd" --bg-fill "$selected" || {
	log "feh failed to set wallpaper for: $selected"
	exit 0
}

exit 0
