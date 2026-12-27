#!/bin/sh
# Builds build/Bloodcast.app
set -eu
cd "$(dirname "$0")"
app=build/Bloodcast.app
mkdir -p "$app/Contents/MacOS"
blood build bloodcast.main -o "$app/Contents/MacOS/Bloodcast"
cat > "$app/Contents/Info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Bloodcast</string>
<key>CFBundleIdentifier</key><string>local.bloodcast</string>
<key>CFBundleExecutable</key><string>Bloodcast</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>LSUIElement</key><true/>
<key>NSAppleEventsUsageDescription</key><string>Bloodcast uses this to run system commands such as Empty Trash and Toggle Dark Mode.</string>
</dict></plist>
P
codesign --force --sign - "$app"
echo "Built $app"
