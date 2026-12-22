<p align="center">
  <a href="https://soul23.mx">
    <picture>
      <source
        media="(prefers-color-scheme: dark)"
        srcset="https://raw.githubusercontent.com/marcogll/mg_data_storage/refs/heads/main/soul23/logo/soul23_logo_wh.png">
      <source
        media="(prefers-color-scheme: light)"
        srcset="https://raw.githubusercontent.com/marcogll/mg_data_storage/refs/heads/main/soul23/logo/soul23_logo_blk.png">
      <img
        src="https://raw.githubusercontent.com/marcogll/mg_data_storage/refs/heads/main/soul23/logo/soul23_logo_blk.png"
        width="110"
        alt="Soul:23">
    </picture>
  </a>
</p>

<h1 align="center">Clipboard Module for Waybar</h1>


[![License: MITNC-1.0](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](https://github.com/the-shop/mitnc/blob/main/LICENSE)

<p align="center">
  Clipboard history module for Waybar in Omarchy.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Shell-3a3a3a?style=flat-square&logo=gnubash&logoColor=white">
  <img src="https://img.shields.io/badge/Waybar-3a3a3a?style=flat-square&logo=waybar&logoColor=white">
  <img src="https://img.shields.io/badge/Hyprland-3a3a3a?style=flat-square&logo=hyprland&logoColor=white">
</p>

---

## Description

Extension that adds a clipboard history button to the Waybar status bar in Omarchy: a clipboard icon (󰈙) that, when clicked, opens Walker's clipboard history provider.

Shell module for Waybar/Hyprland.

## Description

This module adds a clipboard icon (󰈙) to the right side of Waybar that, when clicked, opens Walker's clipboard history provider, allowing you to:

- View clipboard history
- Search through clipboard items
- Select and copy items back to clipboard

## Features

- Integrates with Walker's built-in clipboard provider
- Uses Nerd Font Material Design icon (󰈙)
- Positioned at the far left of the right modules section
- Properly spaced and styled to match Omarchy's aesthetic

## Dependencies

- Walker (included in Omarchy by default)
- Waybar (included in Omarchy by default)
- `cliphist` — Clipboard history manager
- `wl-clipboard` — Wayland clipboard utilities
- `ttf-nerd-fonts-symbols` — Nerd Font symbols for the clipboard icon

The installation script handles all dependencies automatically.

## Installation

### Quick install (one-line)

```bash
bash <(curl -s https://raw.githubusercontent.com/marcogll/omarchy-clipboard-waybar/refs/heads/main/install.sh)
```

### Manual install

```bash
bash ~/.config/omarchy/extensions/clipboard-waybar/install.sh
```

The script will automatically:

1. Detect your package manager (`omarchy-pkg-add`, `yay`, or `pacman`)
2. Install the Nerd Font if not already present
3. Install `cliphist` and `wl-clipboard`
4. Add the module to your Waybar config
5. Add the CSS styling
6. Restart Waybar

## Manual Installation

### 1. Install Nerd Font

The clipboard icon requires a Nerd Font. Install the lightweight symbols package:

```bash
sudo pacman -S ttf-nerd-fonts-symbols ttf-nerd-fonts-symbols-common
```

If unavailable, install via AUR:

```bash
yay -S ttf-jetbrains-mono-nerd
```

Then refresh the font cache:

```bash
fc-cache -fv
```

### 2. Install dependencies

```bash
omarchy-pkg-add cliphist wl-clipboard
```

If the above fails:

```bash
yay -S cliphist wl-clipboard
# or
sudo pacman -S cliphist wl-clipboard
```

### 3. Add module to Waybar config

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

### 4. Add module configuration

Add this to the same file (before the closing `}`):

```jsonc
"custom/clipboard": {
  "format": "󰈙",
  "on-click": "walker -m clipboard",
  "tooltip-format": "Clipboard history (walker)",
  "tooltip": true
}
```

### 5. Add CSS styling

Edit `~/.config/waybar/style.css` and add:

```css
#custom-clipboard {
  min-width: 20px;
  margin: 0 7.5px;
}
```

### 6. Restart Waybar

```bash
omarchy-restart-waybar
# or, if omarchy-restart-waybar is not available:
pkill waybar && waybar &
```

## Usage

- Click the clipboard icon (󰈙) in Waybar
- Walker opens with clipboard history
- Type to search through clipboard items
- Use arrow keys or mouse to select an item
- Press Enter to copy the selected item back to clipboard

You can also access clipboard history directly in Walker by typing `$` followed by your search query.

## Files Modified

- `~/.config/waybar/config.jsonc` — Module configuration
- `~/.config/waybar/style.css` — Module styling

## Uninstallation

1. Remove `"custom/clipboard"` from `modules-right` in `~/.config/waybar/config.jsonc`
2. Remove the `"custom/clipboard"` block from the same file
3. Remove the `#custom-clipboard` block from `~/.config/waybar/style.css`
4. Restart Waybar
