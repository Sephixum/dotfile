local wezterm = require("wezterm")
local config = wezterm.config_builder()
local wallust = require("colors")

-- Window decoration (equivalent to window-decoration = none, gtk-titlebar = false)
config.window_decorations = "NONE"
config.enable_tab_bar = false

-- No close confirmation (confirm-close-surface = false)
config.window_close_confirmation = "NeverPrompt"

-- Transparency + blur (background-opacity = 0.80, background-blur = true)
config.window_background_opacity = 0.80
config.macos_window_background_blur = 20 -- macOS only
-- For Linux (X11/Wayland), blur is handled by your compositor (e.g. picom/hyprland)

-- Font (font-family = JetBrainsMono Nerd Font Mono, font-size = 16)
config.font = wezterm.font("JetBrainsMono Nerd Font Mono")
config.font_size = 16

-- Padding (window-padding-x = 15,15 / window-padding-y = 15,15)
config.window_padding = {
    left = 15,
    right = 15,
    top = 15,
    bottom = 15,
}

config.colors = wallust

-- Theme (equivalent to theme = theme-wallust)
-- wallust generates colors dynamically, so pull them in here.
-- Replace these with your actual wallust colors, or use:
-- wezterm.color.load_scheme("/path/to/your/wallust/wezterm.toml")
-- If wallust supports wezterm, it may generate a scheme file at:
-- ~/.config/wallust/wezterm.toml or similar
-- config.color_scheme = "Tokyo Night" -- placeholder, replace with wallust output

-- Vim scrollback navigation
config.enable_scroll_bar = false
config.scrollback_lines = 10000

local act = wezterm.action
config.keys = {
    -- Scroll up/down by page (like tmux copy mode)
    { key = "u", mods = "CTRL|SHIFT", action = act.ScrollByPage(-0.5) },
    { key = "d", mods = "CTRL|SHIFT", action = act.ScrollByPage(0.5) },
    { key = "k", mods = "CTRL|SHIFT", action = act.ScrollByLine(-1) },
    { key = "j", mods = "CTRL|SHIFT", action = act.ScrollByLine(1) },

    -- Enter copy mode (vim motions: hjkl, v to select, y to yank)
    { key = "[", mods = "CTRL|SHIFT", action = act.ActivateCopyMode },
}

config.keys = {
    { key = "v", mods = "CTRL|SHIFT", action = act.PasteFrom("Clipboard") },
}

-- Copy mode vim keybinds are built-in to wezterm, no extra config needed.
-- In copy mode: hjkl to move, v to select, y to copy, q or Escape to exit.

return config
