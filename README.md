# i3-wallpaper

<!--toc:start-->
- [i3-wallpaper](#i3-wallpaper)
  - [License](#license)
  - [Requirements](#requirements)
  - [Install (using pixi)](#install-using-pixi)
  - [Updating](#updating)
  - [Reload services](#reload-services)
  - [Refresh wallpaper](#refresh-wallpaper)
<!--toc:end-->


Simple cyclic wallpaper service using systemd user services.

Despite the name, this does **not** depend on i3 and works with any X11-based
window manager. However, this service and scripts are very useful for controlling
the wallpaper when using i3wm.

## License

MIT License — see the LICENSE file.

## Requirements

- pixi — https://pixi.sh
- feh — https://feh.finalrewind.org/
- x11-xserver-utils
- fd / fdfind

## Install (using pixi)

Adjust paths and settings in the script and unit files as needed.

From the repo root:

    pixi run install

This will:

- Symlink the wallpaper script to `~/.local/bin`
- Symlink the systemd **user** service and timer to `~/.config/systemd/user`
- Reload the user systemd manager
- Enable and start the timer
- Run the wallpaper service once immediately

The timer will automatically trigger the service after login and periodically
thereafter.

## Updating

After pulling new changes from Git:

    pixi run install

This safely updates symlinks, reloads systemd, and restarts the timer.

## Reload services

If the services goes down for some reason, use the reload task:

    pixi run reload_services

This safely closes reloads the restarts the services.

## Refresh wallpaper

To refresh the wallpaper, either run the script directly or run the pixi task:

    /home/$USER/.local/bin/i3-wallpaper 2>&1
    pixi run reload_services
