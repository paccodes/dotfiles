# Samarkand Night — https://github.com/paccodes/samarkand-vscode-theme

theme_name="samarkand"
display_name="Samarkand"
gtk_theme="Samarkand"

# Terminal — normal
black="#2a3644"
red="#d9646e"
green="#8fbf8a"
yellow="#e3b55e"
blue="#82a7de"
magenta="#d592a8"
cyan="#6cc7ba"
white="#c9bfab"

# Terminal — bright
br_black="#6e7a80"
br_red="#e8858d"
br_green="#afc488"
br_yellow="#edcb86"
br_blue="#a3c0ea"
br_magenta="#e2b0c1"
br_cyan="#8fdbd0"
br_white="#f0e8d8"

# Terminal — indexed 16/17
orange="#e3846c"
br_orange="#c98b4f"

# Surfaces
bg="#141c26"        # root background
bg_alt="#1b2632"    # polybar modules, rofi list background
bg_panel="#1e2a38"  # zathura statusbar, completion, notifications
bg_sel="#2a3d55"    # terminal selection
bg_hl="#2a3d55"     # zathura highlight, completion highlight

# Hues
hue_fg="#e4d9c3"
hue_fg_sel="#e4d9c3"
hue_blue="#82a7de"
hue_green="#8fbf8a"
hue_yellow="#e3b55e"
hue_red="#e5606a"
hue_pink="#d592a8"
hue_purple="#b49bd6"
hue_aqua="#46bdb2"
hue_orange="#e3846c"

# Text
fg="$hue_fg"
fg_sel="$hue_fg_sel"    # terminal selection foreground

# Roles
accent="$hue_aqua"
ok="$hue_green"
warn="$hue_yellow"
error="$hue_red"
highlight="$hue_yellow" # zathura search hits

# Window borders
border_focused="$accent"
border_normal="$bg_hl"
border_active="$ok"

# Polybar accents
ui_blue="$hue_blue"
ui_green="$ok"
ui_yellow="$warn"
ui_red="$error"
ui_aqua="$hue_aqua"
ui_purple="$hue_purple"
ui_orange="$hue_orange"
