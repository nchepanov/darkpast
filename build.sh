#!/bin/sh
# Build the Lazarus project and wrap it in a macOS app bundle.
# Needs: fpc (brew install fpc) and Lazarus source with lazbuild built:
#   git clone --depth 1 -b lazarus_4_8 https://gitlab.com/freepascal.org/lazarus/lazarus.git ~/.local/src/lazarus-4.8
#   make -C ~/.local/src/lazarus-4.8 lazbuild
set -e
cd "$(dirname "$0")"
LAZ="${LAZARUS_DIR:-$HOME/.local/src/lazarus-4.8}"
"$LAZ/lazbuild" --lazarusdir="$LAZ" --ws=cocoa Project1.lpi
./make-app.sh
echo "Run with: open $(pwd)/traffic.app"
