#!/bin/bash

# Clipboard Waybar Module - Installation Script
# Adds a clipboard history button to Waybar using Walker

set -e

WAYBAR_CONFIG="$HOME/.config/waybar/config.jsonc"
WAYBAR_STYLE="$HOME/.config/waybar/style.css"
BACKUP_DIR="$HOME/.config/omarchy/extensions/clipboard-waybar/backups"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Clipboard Waybar Module - Installation${NC}"
echo "========================================"

# Install dependencies
echo -e "${YELLOW}Checking and installing dependencies...${NC}"

install_if_missing() {
    local cmd="$1"
    local pkg="$2"
    
    if ! command -v "$cmd" &> /dev/null; then
        echo -e "${YELLOW}Installing $pkg...${NC}"
        
        # Try omarchy-pkg-add first
        if command -v omarchy-pkg-add &> /dev/null; then
            omarchy-pkg-add "$pkg" || true
        fi
        
        # Fallback to pacman if still not installed
        if ! command -v "$cmd" &> /dev/null; then
            sudo pacman -S --needed --noconfirm "$pkg" || true
        fi
        
        # Check if installation succeeded
        if ! command -v "$cmd" &> /dev/null; then
            echo -e "${RED}Error: Failed to install $pkg. Please install manually: sudo pacman -S $pkg${NC}"
        else
            echo -e "${GREEN}$pkg installed successfully${NC}"
        fi
    fi
}

install_if_missing "cliphist" "cliphist"
install_if_missing "wl-copy" "wl-clipboard"

# Create backup directory
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# Check if files exist
if [ ! -f "$WAYBAR_CONFIG" ]; then
    echo -e "${RED}Error: Waybar config not found at $WAYBAR_CONFIG${NC}"
    exit 1
fi

if [ ! -f "$WAYBAR_STYLE" ]; then
    echo -e "${RED}Error: Waybar style not found at $WAYBAR_STYLE${NC}"
    exit 1
fi

# Backup original files
echo -e "${YELLOW}Backing up configuration files...${NC}"
cp "$WAYBAR_CONFIG" "$BACKUP_DIR/config.jsonc.backup_$TIMESTAMP"
cp "$WAYBAR_STYLE" "$BACKUP_DIR/style.css.backup_$TIMESTAMP"
echo -e "${GREEN}Backups created in $BACKUP_DIR${NC}"

# Check if module already exists
if grep -q '"custom/clipboard"' "$WAYBAR_CONFIG"; then
    echo -e "${YELLOW}Warning: Clipboard module already exists in waybar config${NC}"
    read -p "Do you want to reinstall? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
fi

# Add module to modules-right if not present
echo -e "${YELLOW}Adding clipboard module to waybar config...${NC}"
if ! grep -q '"custom/clipboard"' "$WAYBAR_CONFIG"; then
    # Add custom/clipboard to modules-right array (after the opening bracket)
    sed -i '/"modules-right":\s*\[/,/]/ {
        /"modules-right":\s*\[/!b
        a\    "custom/clipboard",
    }' "$WAYBAR_CONFIG"
    echo -e "${GREEN}Added module to modules-right${NC}"
else
    echo -e "${YELLOW}Module already in modules-right${NC}"
fi

# Add module configuration if not present
if ! grep -q '"custom/clipboard":\s*{' "$WAYBAR_CONFIG"; then
    echo -e "${YELLOW}Adding clipboard module configuration...${NC}"
    # Add configuration before the last }
    sed -i 's/  "tray": {\n    "icon-size": 15,\n    "spacing": 17\n  }\n}/  "tray": {\n    "icon-size": 15,\n    "spacing": 17\n  },\n  "custom\/clipboard": {\n    "format": "󰈙",\n    "on-click": "walker -m clipboard",\n    "tooltip-format": "Clipboard history (walker)",\n    "tooltip": true\n  }\n}/' "$WAYBAR_CONFIG"
    echo -e "${GREEN}Added module configuration${NC}"
else
    echo -e "${YELLOW}Module configuration already present${NC}"
fi

# Add CSS styling if not present
if ! grep -q '#custom-clipboard' "$WAYBAR_STYLE"; then
    echo -e "${YELLOW}Adding clipboard CSS styling...${NC}"
    cat >> "$WAYBAR_STYLE" << 'EOF'

#custom-clipboard {
  min-width: 20px;
  margin: 0 7.5px;
}
EOF
    echo -e "${GREEN}Added CSS styling${NC}"
else
    echo -e "${YELLOW}CSS styling already present${NC}"
fi

# Restart waybar
echo -e "${YELLOW}Restarting waybar...${NC}"
if command -v omarchy-restart-waybar &> /dev/null; then
    omarchy-restart-waybar
    echo -e "${GREEN}Waybar restarted successfully${NC}"
else
    echo -e "${YELLOW}Warning: omarchy-restart-waybar not found. Please restart waybar manually.${NC}"
fi

echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo "Clipboard icon (󰈙) should now appear on the right side of waybar."
echo "Click it to view and search clipboard history."
echo ""
echo "To uninstall, restore backups from: $BACKUP_DIR"
