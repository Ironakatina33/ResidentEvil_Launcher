#!/usr/bin/env bash
set -e

echo "==============================================="
echo "  Resident Evil Launcher - Build Linux"
echo "==============================================="
echo

# Vérifier/installer PyInstaller
if ! command -v pyinstaller >/dev/null 2>&1; then
    echo "[*] PyInstaller non trouvé, installation..."
    python3 -m pip install --upgrade pip
    python3 -m pip install pyinstaller
fi

echo
echo "[*] Nettoyage des anciens builds..."
rm -rf dist build resident-evil-launcher.spec

echo
echo "[*] Construction du binaire Linux..."

# Sur Linux, l'icône est optionnelle, mais PyInstaller accepte un PNG
pyinstaller main.py \
  --noconsole \
  --name resident-evil-launcher \
  --icon umbrella_icon.png

echo
echo "==============================================="
echo "  Build Linux terminé !"
echo "  -> dist/resident-evil-launcher"
echo "==============================================="
