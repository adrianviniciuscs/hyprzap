#!/bin/bash

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
BOLD='\033[1m'
DIM='\033[2m'
NC='\033[0m'

INSTALL_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo -e "${CYAN}"
cat << 'EOF'
 _                                     
| |                                    
| |__  _   _ _ __  _ __ ______ _ _ __  
| '_ \| | | | '_ \| '__|_  / _` | '_ \ 
| | | | |_| | |_) | |   / / (_| | |_) |
|_| |_|\__, | .__/|_|  /___\__,_| .__/ 
        __/ | |                 | |    
       |___/|_|                 |_|    
EOF
echo -e "${NC}"
echo -e "${DIM}  WhatsApp Web client for Hyprland${NC}"
echo ""

# Check for npm
if ! command -v npm &> /dev/null; then
    echo -e "${RED}[x]${NC} npm not found. Please install Node.js first."
    exit 1
fi

# Install dependencies
echo -e "${DIM}  Installing dependencies...${NC}"
npm install --silent
echo -e "${GREEN}[*]${NC} Dependencies installed"

# Create launcher script
mkdir -p ~/.local/bin
cat > ~/.local/bin/hyprzap << EOF
#!/bin/bash
cd "$INSTALL_DIR"
npm start
EOF
chmod +x ~/.local/bin/hyprzap
echo -e "${GREEN}[*]${NC} Launcher created"

# Create desktop entry
mkdir -p ~/.local/share/applications
cat > ~/.local/share/applications/hyprzap.desktop << EOF
[Desktop Entry]
Name=HyprZap
Comment=WhatsApp Web Client
Exec=$HOME/.local/bin/hyprzap
Icon=$INSTALL_DIR/assets/icon.png
Terminal=false
Type=Application
Categories=Network;Chat;InstantMessaging;
StartupWMClass=hyprzap
EOF
echo -e "${GREEN}[*]${NC} Desktop entry added"

echo ""
echo -e "${GREEN}${BOLD}  Done.${NC} Launch HyprZap from your app menu."
echo ""
