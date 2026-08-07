# Tokyo Night Storm — https://github.com/folke/tokyonight.nvim

theme_name="tokyonight"
display_name="Tokyo Night"
gtk_theme="TokyoNight"

# Terminal — normal
black="#1d202f"
red="#f7768e"
green="#9ece6a"
yellow="#e0af68"
blue="#7aa2f7"
magenta="#bb9af7"
cyan="#7dcfff"
white="#a9b1d6"

# Terminal — bright
br_black="#444a73"
br_red="#ff757f"
br_green="#c3e88d"
br_yellow="#ffc777"
br_blue="#82aaff"
br_magenta="#c099ff"
br_cyan="#86e1fc"
br_white="#c0caf5"

# Terminal — indexed 16/17
orange="#ff9e64"
br_orange="#ff966c"

# Surfaces
bg="#24283b"        # root background
bg_alt="#292e42"    # polybar modules, rofi list background
bg_panel="#292e42"  # zathura statusbar, completion, notifications
bg_sel="#3b4261"    # terminal selection
bg_hl="#414868"     # zathura highlight, completion highlight

# Hues
hue_fg="#c0caf5"
hue_fg_sel="#c0caf5"
hue_blue="#7aa2f7"
hue_green="#9ece6a"
hue_yellow="#e0af68"
hue_red="#f7768e"
hue_pink="#ff007c"
hue_purple="#bb9af7"
hue_aqua="#73daca"
hue_orange="#ff9e64"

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
