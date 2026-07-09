#!/bin/bash
# Builds "Stirling PDF.app" (a launcher for the local Docker container)
# and installs it into ~/Applications. Uses only built-in macOS tools.
set -euo pipefail
cd "$(dirname "$0")"

APP="build/Stirling PDF.app"
rm -rf build
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

echo "Rendering icon…"
ICONSET="build/AppIcon.iconset"
mkdir -p "$ICONSET"
render() {
    qlmanage -t -s "$1" -o build icon.svg >/dev/null 2>&1
    mv build/icon.svg.png "$ICONSET/$2"
}
render 16   icon_16x16.png
render 32   icon_16x16@2x.png
render 32   icon_32x32.png
render 64   icon_32x32@2x.png
render 128  icon_128x128.png
render 256  icon_128x128@2x.png
render 256  icon_256x256.png
render 512  icon_256x256@2x.png
render 512  icon_512x512.png
render 1024 icon_512x512@2x.png
iconutil --convert icns --output "$APP/Contents/Resources/AppIcon.icns" "$ICONSET"

cp launcher.sh "$APP/Contents/MacOS/launcher"
chmod +x "$APP/Contents/MacOS/launcher"

cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>Stirling PDF</string>
    <key>CFBundleDisplayName</key>
    <string>Stirling PDF</string>
    <key>CFBundleIdentifier</key>
    <string>local.danielkang.stirling-launcher</string>
    <key>CFBundleExecutable</key>
    <string>launcher</string>
    <key>CFBundleIconFile</key>
    <string>AppIcon</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
PLIST

xattr -cr "$APP"
codesign --force --sign - "$APP"

mkdir -p "$HOME/Applications"
rm -rf "$HOME/Applications/Stirling PDF.app"
cp -R "$APP" "$HOME/Applications/"
echo "Done: ~/Applications/Stirling PDF.app"
