# Clipboard Module for Waybar

Extension that adds a clipboard history button to the Waybar status bar in Omarchy.

## Description

This module adds a clipboard icon to the right side of Waybar that, when clicked, opens Walker's clipboard history provider, allowing you to:
- View clipboard history
- Search through clipboard items
- Select and copy items back to clipboard

## Features

- Integrates with Walker's built-in clipboard provider
- Uses Nerd Font icon (󰈙)
- Positioned at the far left of the right modules section
- Properly spaced and styled to match Omarchy's aesthetic

## Dependencies

- Walker (included in Omarchy by default)
- Waybar (included in Omarchy by default)
- `cliphist` - Clipboard history manager
- `wl-clipboard` - Wayland clipboard utilities

The installation script will automatically install these dependencies using `omarchy-pkg-add` or `sudo pacman`.

## Installation

### Quick install (one-line)

```bash
bash <(curl -s https://raw.githubusercontent.com/marcogll/omarchy-clipboard-waybar/refs/heads/main/install.sh)
```

### Manual install

Run the installation script:

```bash
bash ~/.config/omarchy/extensions/clipboard-waybar/install.sh
```

## Manual Installation

### 1. Install dependencies

```bash
omarchy-pkg-add cliphist wl-clipboard
```

If the above fails, install manually:

```bash
sudo pacman -S cliphist wl-clipboard
```

### 2. Add module to Waybar config

Edit `~/.config/waybar/config.jsonc` and add `"custom/clipboard"` to the `modules-right` array:

```jsonc
"modules-right": [
  "custom/clipboard",
  "tray",
  "bluetooth",
  "network",
  "pulseaudio",
  "cpu",
  "battery"
],
```

### 3. Add module configuration

Add this to the same file (before the closing `}`):

```jsonc
"custom/clipboard": {
  "format": "󰈙",
  "on-click": "walker -m clipboard",
  "tooltip-format": "Clipboard history (walker)",
  "tooltip": true
}
```

### 4. Add CSS styling

Edit `~/.config/waybar/style.css` and add:

```css
#custom-clipboard {
  min-width: 20px;
  margin: 0 7.5px;
}
```

### 5. Restart Waybar

```bash
omarchy-restart-waybar
```

## Usage

- Click the clipboard icon (󰈙) in Waybar
- Walker opens with clipboard history
- Type to search through clipboard items
- Use arrow keys or mouse to select an item
- Press Enter to copy selected item back to clipboard

## Walker Clipboard Prefix

You can also access clipboard history directly in Walker by typing `$` followed by your search query.

## Files Modified

- `~/.config/waybar/config.jsonc` - Module configuration
- `~/.config/waybar/style.css` - Module styling

## Uninstallation

Remove the `"custom/clipboard"` entry from `modules-right` in waybar config, delete the module configuration, and remove the CSS styling. Then restart waybar.
