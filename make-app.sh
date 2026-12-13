#!/bin/sh
# Wrap the built binary in a minimal macOS app bundle.
set -e
cd "$(dirname "$0")"
APP=traffic.app
rm -rf "$APP"; mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp traffic "$APP/Contents/MacOS/traffic"
cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleExecutable</key><string>traffic</string>
  <key>CFBundleIdentifier</key><string>local.darkpast.traffic</string>
  <key>CFBundleName</key><string>Traffic</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
echo "built $APP"
