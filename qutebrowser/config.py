config.load_autoconfig(False)
config.source("wallust_colors.py")

# Force dark mode for all webpages
c.colors.webpage.darkmode.enabled = True

# Strategy: Only modify colors, don't touch images
c.colors.webpage.darkmode.policy.images = 'never'

# Use a better darkening algorithm (CIELAB is usually the most natural)
c.colors.webpage.darkmode.algorithm = 'lightness-cielab'

# Tell websites you prefer a dark color scheme (for sites with native dark modes)
c.colors.webpage.preferred_color_scheme = 'dark'
