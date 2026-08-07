# Kanagawa Wave — https://github.com/rebelot/kanagawa.nvim

theme_name="kanagawa"
display_name="Kanagawa"
gtk_theme="Kanagawa"

# Terminal — normal
black="#090618"
red="#c34043"
green="#76946a"
yellow="#c0a36e"
blue="#7e9cd8"
magenta="#957fb8"
cyan="#6a9589"
white="#c8c093"

# Terminal — bright
br_black="#727169"
br_red="#e82424"
br_green="#98bb6c"
br_yellow="#e6c384"
br_blue="#7fb4ca"
br_magenta="#938aa9"
br_cyan="#7aa89f"
br_white="#dcd7ba"

# Terminal — indexed 16/17
orange="#ffa066"
br_orange="#ff5d62"

# Surfaces
bg="#1f1f28"        # root background
bg_alt="#363646"    # polybar modules, rofi list background
bg_panel="#2a2a37"  # zathura statusbar, completion, notifications
bg_sel="#2d4f67"    # terminal selection
bg_hl="#54546d"     # zathura highlight, completion highlight

# Hues
hue_fg="#dcd7ba"
hue_fg_sel="#c8c093"
hue_blue="#7e9cd8"
hue_green="#98bb6c"
hue_yellow="#e6c384"
hue_red="#e46876"
hue_pink="#d27e99"
hue_purple="#957fb8"
hue_aqua="#7aa89f"
hue_orange="#ffa066"

# Text
fg="$hue_fg"
fg_sel="$hue_fg_sel"    # terminal selection foreground

# Roles
accent="$hue_blue"
ok="$hue_green"
warn="$hue_yellow"
error="$hue_red"
highlight="$hue_pink"   # zathura search hits

# Window borders
border_focused="$accent"
border_normal="$bg_hl"
border_active="$ok"

# Polybar accents
ui_blue="$accent"
ui_green="$ok"
ui_yellow="$warn"
ui_red="$error"
ui_aqua="$hue_aqua"
ui_purple="$hue_purple"
ui_orange="$hue_orange"
