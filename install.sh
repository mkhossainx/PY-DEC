#!/data/data/com.termux/files/usr/bin/bash
#
# PY DEC installer for Termux
# Powered by BIZ FACTORY  |  Telegram: @bizft
#
# Installs the "pydec" command so that typing `pydec` anywhere opens the tool.

set -e

# ─── colours ───
R="\033[91m"; G="\033[92m"; Y="\033[93m"; C="\033[96m"; M="\033[95m"
B="\033[1m"; D="\033[2m"; RST="\033[0m"

echo ""
echo -e "${C}${B} ██████ ██ ▄█▀    ██████  ██░ ██  ▒█████   ██████  ██░ ██${RST}"
echo -e "${C}${B}██    ██ ██░     ▒██    ▒ ▓██░ ██▒▒██▒  ██▒▒██    ▒ ▓██░ ██▒${RST}"
echo -e "${C}${B}░ ▓██▄   ▓█      ░ ▓██▄   ▒██▀▀██░▒██░  ██▒░ ▓██▄   ▒██▀▀██░${RST}"
echo -e "${C}${B} ▒████   ▓█▒      ▒████   ░▓█ ░██ ▒██   ██░ ▒████   ░▓█ ░██${RST}"
echo -e "${C}${B} ▒██▒   ▒▒░  ██  ▒██▒   ▒▒██░ ██▒░ ████▓▒░▒██▒   ▒▒██░ ██▒${RST}"
echo -e "${C}${B} ▒ ░░   ░ ░  ▒   ▒ ░   ▒ ░ ▓██▒░ ▒░▒░▒░ ▒ ░   ▒ ░ ▓██▒${RST}"
echo -e "${C}${B}   ░    ░ ░  ░       ░ ░    ▒ ░ ░ ░ ▒ ▒░ ░     ░ ░    ▒ ░${RST}"
echo ""
echo -e "${M}${B}        ▸ P Y   D E C ◂${RST}"
echo -e "${D}        Installing... please wait${RST}"
echo -e "${Y}        ⚡ Powered by BIZ FACTORY${RST}"
echo -e "${G}        📱 Telegram: @bizft${RST}"
echo ""

# ─── resolve paths ───
PREFIX="/data/data/com.termux/files/usr"
BIN_DIR="$PREFIX/bin"
INSTALL_DIR="$PREFIX/share/pydec"
SCRIPT_SRC="$(cd "$(dirname "$0")" && pwd)/pydec"

# Allow overriding the source via argument (for pip-style installs)
if [ -n "$1" ]; then
    SCRIPT_SRC="$1"
fi

if [ ! -f "$SCRIPT_SRC" ]; then
    # fallback: look beside this installer
    SCRIPT_SRC="$(cd "$(dirname "$0")" && pwd)/pydec"
fi

if [ ! -f "$SCRIPT_SRC" ]; then
    echo -e "${R}✘ Cannot find the pydec tool script.${RST}"
    echo -e "${D}  Place 'pydec' next to this installer, or pass its path as argument.${RST}"
    exit 1
fi

# ─── ensure python ───
if ! command -v python >/dev/null 2>&1; then
    echo -e "${Y}▸ Python not found — installing python...${RST}"
    pkg install -y python
fi

# ─── install files ───
mkdir -p "$INSTALL_DIR"
cp "$SCRIPT_SRC" "$INSTALL_DIR/pydec"
chmod +x "$INSTALL_DIR/pydec"

# ─── create wrapper in bin ───
cat > "$BIN_DIR/pydec" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
exec python "$INSTALL_DIR/pydec" "\$@"
EOF
chmod +x "$BIN_DIR/pydec"

echo -e "${G}${B}  ✔  Installed successfully!${RST}"
echo ""
echo -e "${C}  Now just type:${RST}  ${B}pydec${RST}"
echo -e "${D}  (restart Termux / run 'source ~/.bashrc' if the command isn't found yet)${RST}"
echo ""
echo -e "${Y}  ⚡ Powered by BIZ FACTORY  ${G}|  📱 @bizft${RST}"
echo ""
