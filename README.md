# i3-wallpaper

Simple cyclic wallpaper service for i3wm
Simple cyclic wallpaper service for i3wm

## Requirements

- pixi (<https://pixi.sh>)
- feh (<https://feh.finalrewind.org/>)
- x11-xserver-utils

## Install (using pixi)

Change the settings to what it needed, see the notes in the script and service files.

From the repo root:

    pixi run install

This will symlink the wallpaper script to ~/.local/bin, install the systemd user
unit and timer into ~/.config/systemd/user, reload the user systemd manager,
enable the service and timer, then finally run the service once immediately.

Add this line to the i3wm config file to execute the service script ones at the
start after i3 had loaded.

    exec_always --no-startup-id systemctl --user start i3-wallpaper.service

This will enable i3-wallpaper to run and set the wallpaper after login and i3wm
had loaded.

## License

This code is under MIT license, see the LICENSE file for more information.
