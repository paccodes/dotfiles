# Gruvbox Dark (Medium) — https://github.com/morhetz/gruvbox

theme_name="gruvbox"
display_name="Gruvbox"
gtk_theme="Gruvbox"

# Terminal — normal
black="#282828"
red="#cc241d"
green="#98971a"
yellow="#d79921"
blue="#458588"
magenta="#b16286"
cyan="#689d6a"
white="#a89984"

# Terminal — bright
br_black="#928374"
br_red="#fb4934"
br_green="#b8bb26"
br_yellow="#fabd2f"
br_blue="#83a598"
br_magenta="#d3869b"
br_cyan="#8ec07c"
br_white="#ebdbb2"

# Terminal — indexed 16/17
orange="#d65d0e"
br_orange="#fe8019"

# Surfaces
bg="#282828"        # root background
bg_alt="#3c3836"    # polybar modules, rofi list background
bg_panel="#3c3836"  # zathura statusbar, completion, notifications
bg_sel="#504945"    # terminal selection
bg_hl="#504945"     # zathura highlight, completion highlight

# Hues
hue_fg="#ebdbb2"
hue_fg_sel="#ebdbb2"
hue_blue="#83a598"
hue_green="#b8bb26"
hue_yellow="#fabd2f"
hue_red="#fb4934"
hue_pink="#d3869b"
hue_purple="#d3869b"
hue_aqua="#8ec07c"
hue_orange="#fe8019"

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
