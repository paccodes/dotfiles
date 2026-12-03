# Dotfiles

My dotfiles for [Arch Linux](https://archlinux.org/), using [BSPWM](https://github.com/baskerville/bspwm/), heavily inspired by [Axyl OS](https://axyl-os.github.io/), "a Linux distro centered on tiling window managers" - along with the installation process.

![dotfiles](./dotfiles.png)

## What's in here

| Path                 | Contents                                                                  |
| -------------------- | ------------------------------------------------------------------------- |
| `.xinitrc`           | X session entry point: merges Xresources, then `exec bspwm`               |
| `.config/fish/`      | Shell: aliases, `startx` on tty1 login, greeting                          |
| `.config/bspwm/`     | Window manager: gaps, borders, per-application workspace rules, autostart |
| `.config/sxhkd/`     | Every keybinding                                                          |
| `.config/alacritty/` | Terminal                                                                  |
| `.config/dunst/`     | Notifications (generated)                                                 |
| `.config/picom/`     | Compositor: rounded corners, fading, transparency                         |
| `.config/polybar/`   | Bar: modules, decorations, launcher                                       |
| `.config/rofi/`      | Launcher and menu styling                                                 |
| `.config/zathura/`   | Document viewer (generated)                                               |
| `.config/feh/`       | Wallpaper restore, resolved from the active theme                         |
| `.config/theme/`     | Palettes, wallpapers and templates the theme switcher reads               |
| `.themes/`           | Gruvbox, Kanagawa, Samarkand and Tokyo Night GTK 2/3 widget themes        |
| `usr/local/bin/`     | Scripts everything else calls                                             |
| `usr/share/fonts/`   | Iosevka Nerd Font, used by the bar                                        |
| `install.txt`        | Arch installation guide, step by step and start to finish                 |
| `packages.txt`       | Everything to install, split by repository                                |
| `post_install.txt`   | The handful of settings that cannot be scripted                           |

The desktop is Alacritty, Polybar, Rofi, dunst, picom, i3lock-color and fish,
on X11 via `startx` — there is no display manager, `.config/fish/config.fish`
starts X on login to tty1.

## Themes

Four colour schemes ship here, [Gruvbox](https://github.com/morhetz/gruvbox),
[Kanagawa](https://github.com/rebelot/kanagawa.nvim),
[Samarkand](https://github.com/paccodes/samarkand-vscode-theme) (Night) and
[Tokyo Night](https://github.com/folke/tokyonight.nvim). Switch between them
with `super + a`, or from a shell:

```
theme            # print the active theme
theme --list     # list available themes
theme kanagawa   # switch
```

A theme is a single palette file in `.config/theme/palettes/` plus a matching
wallpaper in `.config/theme/wallpapers/`. Terminal, bar, window borders,
notifications, launcher, document viewer, lock screen, wallpaper and GTK widget
theme all follow from it — the ones that cannot include a colour file are
generated from `.config/theme/templates/`, so they are ignored by git. Adding
another scheme means writing one palette, dropping in one wallpaper, and putting
a GTK theme in `.themes/` for the palette's `gtk_theme` to name.

`theme <name>` points `.config/theme/current` at the chosen palette, renders
every template through `envsubst`, then reloads the bar, borders, notification
daemon and wallpaper in place. Anything that reads its config at launch —
Rofi, zathura, the lock screen — picks the new colours up next time it starts,
and GTK applications that are already open need a restart. Because the palette
is a plain shell file, `bspwmrc`, `fehbg` and `lock` just source it.

## Workspaces

Eight per monitor, and applications are sent to a fixed one by
`.config/bspwm/bspwmrc`:

| 1         | 2        | 3     | 4         | 5    | 6     | 7     | 8        |
| --------- | -------- | ----- | --------- | ---- | ----- | ----- | -------- |
| Terminals | Browsers | Files | Documents | Code | Media | Games | Settings |

Alacritty launched with `terminal -f` gets the class `Alafloat`, which is one of
the rules that makes a window float.

## Keybindings

All of them live in `.config/sxhkd/sxhkdrc`; the ones worth knowing:

| Keys                              | Action                                                        |
| --------------------------------- | ------------------------------------------------------------- |
| `super + Return`                  | Terminal (`+ shift` floating, `super + shift + s` fullscreen) |
| `super + x` / `s` / `m` / `a`     | Power, screenshot, application and theme menus                |
| `super + c`                       | Close window                                                  |
| `super + {h,j,k,l}`               | Focus in direction (`+ shift` to swap)                        |
| `super + {1-8}`                   | Focus workspace (`+ shift` to send window there)              |
| `super + {t,f}`                   | Tiled / fullscreen (`super + space` toggles floating)         |
| `super + ctrl + {h,j,k,l}`        | Preselect a split direction                                   |
| `super + alt + {h,j,k,l}`         | Grow window (`+ shift` to shrink)                             |
| `super + shift + {w,t,f,b,c,i,g}` | Firefox, gFTP, Thunar, Deluge, Code, GIMP, snes9x             |
| `Print`                           | Screenshot (`ctrl +` window, `ctrl + shift +` selection)      |
| `ctrl + alt + l`                  | Lock                                                          |
| `super + Escape`                  | Reload sxhkd                                                  |

## Scripts

`usr/local/bin/`, all on `PATH`, called from keybindings and from the bar:

| Script        | Purpose                                                          |
| ------------- | ---------------------------------------------------------------- |
| `brightness`  | xbacklight, with notifications                                   |
| `color-gpick` | Pick a colour on screen and copy it to the clipboard             |
| `colorscript` | Print a random one of the `colorscripts/` on shell start         |
| `commandmenu` | Rofi application launcher                                        |
| `lock`        | i3lock-color, coloured from the active palette                   |
| `powermenu`   | Suspend, lock, shut down, reboot, log out                        |
| `ssmenu`      | Screenshot menu, wrapping `takeshot`                             |
| `takeshot`    | Screenshot: whole screen, active window or selection             |
| `terminal`    | Alacritty wrapper: normal, floating, fullscreen or run a command |
| `theme`       | Switch the colour scheme of the whole desktop                    |
| `thememenu`   | Rofi front end for `theme`, marking the active one               |
| `volume`      | pamixer, with notifications                                      |

## Installation

`install.txt` is the whole sequence, from `iwctl` through partitioning,
`pacstrap`, GRUB and user creation to copying these files into place; the
package lists it refers to are in `packages.txt`. `post_install.txt` covers what
is left: the icon theme, and the applications that carry their own themes and
have to be matched to the colour scheme by hand.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
