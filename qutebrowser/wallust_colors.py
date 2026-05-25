# ~/.config/wallust/qutebrowser_colors.py
import qutebrowser.api.config

c = c  # To keep linters happy

# Wallust palette
bg = "#010000"
fg = "#FFE6B4"
cursor = "#ED761A"
error = "#A43D30"
accent = "#ED761A"
warn = "#9A8A7A"

# Completion widget
# c.colors.completion.bg = bg
c.colors.completion.fg = fg
c.colors.completion.item.selected.bg = accent
c.colors.completion.item.selected.fg = bg
c.colors.completion.match.fg = cursor

# Statusbar
c.colors.statusbar.normal.bg = bg
c.colors.statusbar.normal.fg = fg
c.colors.statusbar.insert.bg = accent
c.colors.statusbar.insert.fg = bg

# Tabs
c.colors.tabs.even.bg = bg
c.colors.tabs.odd.bg = bg
c.colors.tabs.even.fg = fg
c.colors.tabs.odd.fg = fg
c.colors.tabs.selected.even.bg = accent
c.colors.tabs.selected.odd.bg = accent
