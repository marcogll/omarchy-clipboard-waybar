#!/bin/bash
set -e

echo "==> Installing Clipboard Module for Waybar..."

# ─── Detect package manager ────────────────────────────────────────────────────
pkg_install() {
  if command -v omarchy-pkg-add &>/dev/null; then
    omarchy-pkg-add "$@"
  elif command -v yay &>/dev/null; then
    yay -S --noconfirm "$@"
  elif command -v pacman &>/dev/null; then
    sudo pacman -S --noconfirm "$@"
  else
    echo "ERROR: No supported package manager found (omarchy-pkg-add, yay, pacman)."
    exit 1
  fi
}

# ─── 1. Install Nerd Font ──────────────────────────────────────────────────────
# The clipboard icon (󰈙) is a Material Design Icon included in nerd fonts.
# We install ttf-nerd-fonts-symbols (symbols-only, lightweight) plus
# JetBrainsMono Nerd Font as the full patched font Omarchy typically uses.
echo "==> Installing Nerd Fonts..."

if fc-list | grep -qi "nerd"; then
  echo "==> A Nerd Font is already installed, skipping."
else
  # Try the lightweight symbols-only package first (available in Arch extra)
  if pkg_install ttf-nerd-fonts-symbols ttf-nerd-fonts-symbols-common 2>/dev/null; then
    echo "==> ttf-nerd-fonts-symbols installed."
  else
    # Fallback: install JetBrainsMono Nerd Font from AUR
    echo "==> Falling back to ttf-jetbrains-mono-nerd from AUR..."
    pkg_install ttf-jetbrains-mono-nerd
  fi
  # Refresh font cache
  fc-cache -fv &>/dev/null
  echo "==> Font cache updated."
fi

# ─── 2. Install dependencies ───────────────────────────────────────────────────
echo "==> Installing dependencies (cliphist, wl-clipboard)..."
pkg_install cliphist wl-clipboard

# ─── 3. Edit Waybar config ─────────────────────────────────────────────────────
WAYBAR_CONFIG="$HOME/.config/waybar/config.jsonc"

if [ ! -f "$WAYBAR_CONFIG" ]; then
  echo "ERROR: Waybar config not found at $WAYBAR_CONFIG"
  exit 1
fi

# Add "custom/clipboard" to modules-right if not already present
if grep -q '"custom/clipboard"' "$WAYBAR_CONFIG"; then
  echo "==> custom/clipboard already present in Waybar config, skipping."
else
  echo "==> Adding custom/clipboard to modules-right..."
  # Insert "custom/clipboard" as the first item in modules-right
  sed -i 's|"modules-right": \[|"modules-right": [\n    "custom/clipboard",|' "$WAYBAR_CONFIG"
fi

# Add module definition block if not already present
if grep -q '"custom/clipboard"' "$WAYBAR_CONFIG" && grep -q '"on-click": "walker -m clipboard"' "$WAYBAR_CONFIG"; then
  echo "==> Module definition already present, skipping."
else
  echo "==> Adding module definition..."
  # Insert before the last closing brace of the file
  sed -i '$ s/}/,\n  "custom\/clipboard": {\n    "format": "󰈙",\n    "on-click": "walker -m clipboard",\n    "tooltip-format": "Clipboard history (walker)",\n    "tooltip": true\n  }\n}/' "$WAYBAR_CONFIG"
fi

# ─── 4. Edit Waybar CSS ────────────────────────────────────────────────────────
WAYBAR_CSS="$HOME/.config/waybar/style.css"

if [ ! -f "$WAYBAR_CSS" ]; then
  echo "WARNING: style.css not found at $WAYBAR_CSS, creating it..."
  touch "$WAYBAR_CSS"
fi

if grep -q '#custom-clipboard' "$WAYBAR_CSS"; then
  echo "==> CSS rule already present, skipping."
else
  echo "==> Adding CSS styling..."
  cat >> "$WAYBAR_CSS" <<'EOF'

#custom-clipboard {
  min-width: 20px;
  margin: 0 7.5px;
}
EOF
fi

# ─── 5. Restart Waybar ─────────────────────────────────────────────────────────
echo "==> Restarting Waybar..."
if command -v omarchy-restart-waybar &>/dev/null; then
  omarchy-restart-waybar
else
  pkill waybar || true
  nohup waybar &>/dev/null &
fi

echo ""
echo "✓ Clipboard module installed successfully!"
echo "  Click the 󰈙 icon in Waybar to open clipboard history."
