# PY DEC

```
 ██████ ██ ▄█▀    ██████  ██░ ██  ▒█████   ██████  ██░ ██
██    ██ ██░     ▒██    ▒ ▓██░ ██▒▒██▒  ██▒▒██    ▒ ▓██░ ██▒
░ ▓██▄   ▓█      ░ ▓██▄   ▒██▀▀██░▒██░  ██▒░ ▓██▄   ▒██▀▀██░
 ▒████   ▓█▒      ▒████   ░▓█ ░██ ▒██   ██░ ▒████   ░▓█ ░██
 ▒██▒   ▒▒░  ██  ▒██▒   ▒▒██░ ██▒░ ████▓▒░▒██▒   ▒▒██░ ██▒
 ▒ ░░   ░ ░  ▒   ▒ ░   ▒ ░ ▓██▒░ ▒░▒░▒░ ▒ ░   ▒ ░ ▓██▒
   ░    ░ ░  ░       ░ ░    ▒ ░ ░ ░ ▒ ▒░ ░     ░ ░    ▒ ░
```

### ▸ P Y  D E C ◂ — Multi-Layer Python Decoder

⚡ **Powered by BIZ FACTORY** · 📱 Telegram: **[@bizft](https://t.me/bizft)**

---

PY DEC is a **multi-layer Python obfuscation decoder** that automatically detects and peels layers of `base64`, `zlib`, `marshal`, `bz2`, `lzma`, and `pickle` — revealing the original source code hidden inside obfuscated scripts.

Works on **Termux (Android)**, **Linux**, **macOS**, and **Windows**.

## ✨ Features

| Feature | Description |
|---|---|
| 🔍 Multi-layer auto-detection | Tries every common combination on each layer |
| 🧅 base64 + zlib | Standard and reversed base64 |
| 🧅 base64 + marshal | Unmarshals code objects |
| 🧅 base64 + zlib + marshal | Combo layers |
| 🧅 bz2 / lzma / pickle | Alternative compression / serialization |
| 🧠 Smart blob extraction | Picks the longest `b'...'` literal — no false splits |
| 📜 Code object disassembly | Uses `dis` to dump bytecode if final layer is a code object |
| 🎨 Interactive colourful UI | ANSI colours, progress bars, ASCII banner |
| 📁 File or inline paste | Decode from a file path or paste payload directly |
| 📱 Mobile + Desktop friendly | Works great in Termux and desktop terminals |

## 🚀 Quick Install (Termux)

```bash
# 1. Clone this repo
git clone https://github.com/mkhossainx/PY-DEC.git
cd PY-DEC

# 2. Run the installer
bash install.sh

# 3. Open the tool
pydec
```

> The installer checks for Python (installs it if missing via `pkg install python`), copies `pydec` to `$PREFIX/share/pydec/`, and creates a `pydec` wrapper in `$PREFIX/bin/`.

## 📖 Usage

Once you run `pydec`, you'll see the menu:

```
  1. Decode a file
  2. Decode (paste payload inline)
  3. About / Credits
  0. Exit
```

**Option 1 — Decode a file:**
```
▸ Choose: 1
Enter encoded file path: obfuscated_script.py
Output file path [decoded.py]:
Max layers to try [200]:
```

PY DEC will peel each layer with a progress bar and method label, then save the original source to your output file.

### Example Output

```
  Layer   1 │ ████░░░░░░░░░░░░░░░░░░░░░░░░░░ │ b64-rev + zlib
  Layer   2 │ ████████░░░░░░░░░░░░░░░░░░░░░░░░ │ b64-rev + zlib
  Layer   3 │ ████████████░░░░░░░░░░░░░░░░░░░░ │ b64 + marshal

  ✔  Decoded 3 layer(s)
  ⤷ Source saved → decoded.py
  Size: 1,247 bytes
```

## 📂 Repository Structure

```
PY-DEC/
├── pydec               # Main tool (Python script)
├── install.sh          # Termux installer
├── README.md            # This file
├── POST_TEMPLATE.md     # Telegram channel post template
├── LICENSE              # MIT License
└── .gitignore
```

## ⚠️ Disclaimer

This tool is for **educational and research purposes only**. Always read and understand decoded code — never run untrusted scripts blindly. PY DEC is a static-analysis unpacker, not a malware remover or antivirus replacement.

## 📜 License

MIT License — see [LICENSE](LICENSE).

## 👥 Credits

**Tool:** PY DEC  
**Developer:** BIZ FACTORY  
**Channel:** [@bizft](https://t.me/bizft)  
**Purpose:** Python obfuscation analysis & research

---

⚡ Powered by **BIZ FACTORY** · 📱 [@bizft](https://t.me/bizft)
