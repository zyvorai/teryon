#!/bin/sh
# Copyright 2026 Zyvor AI Labs · https://zyvor.dev
# SPDX-License-Identifier: LicenseRef-Zyvor-Production-2.0

# Build, sign and notarize TERYON.app, then wrap it in a .dmg and a .pkg.
# Run on the Mac mini. The .pkg step needs the GUI session (see docs/DEPLOYMENT.md).
# Required environment (keep these out of the repo):
#   MACORA_SIGN_IDENTITY   "Developer ID Application: ..." identity name
#   DEVELOPER_ID_INSTALLER "Developer ID Installer: ..." identity name
#   NOTARY_PROFILE         notarytool keychain profile name
#   NOTARY_KEYCHAIN        (optional) keychain file that holds that profile
set -eu
test "$(uname -s)" = Darwin || { echo "Run this on macOS" >&2; exit 1; }
cd "$(dirname "$0")/.."
export PATH="$HOME/.cargo/bin:$PATH"

APP_ID="${MACORA_SIGN_IDENTITY:?set MACORA_SIGN_IDENTITY}"
SKIP_PKG="${SKIP_PKG:-}"   # set to 1 to build only the .dmg (the .pkg step needs the GUI session)
PKG_ID="${DEVELOPER_ID_INSTALLER:-}"
[ -n "$SKIP_PKG" ] || : "${DEVELOPER_ID_INSTALLER:?set DEVELOPER_ID_INSTALLER (or SKIP_PKG=1)}"
PROFILE="${NOTARY_PROFILE:?set NOTARY_PROFILE}"
version=$(sed -n 's/^version = "\(.*\)"/\1/p' Cargo.toml | head -1)
app=dist/TERYON.app
dmg="dist/TERYON-$version.dmg"
pkg="dist/TERYON-$version.pkg"

rm -rf "$app" "$dmg" "$pkg"
scripts/bundle-macos.sh

codesign --force --options runtime --timestamp --sign "$APP_ID" "$app/Contents/Library/TeryonNotifier.app"
codesign --force --options runtime --timestamp --sign "$APP_ID" "$app/Contents/Library/TeryonMenu.app"
codesign --force --options runtime --timestamp --sign "$APP_ID" "$app/Contents/MacOS/teryon"
codesign --force --options runtime --timestamp --sign "$APP_ID" "$app"
codesign --verify --strict --verbose=2 "$app"

# Notarize and staple the .app itself before it is copied anywhere, so a first launch works offline.
appzip=$(mktemp -d)
ditto -c -k --keepParent "$app" "$appzip/TERYON.zip"
xcrun notarytool submit "$appzip/TERYON.zip" --keychain-profile "$PROFILE" ${NOTARY_KEYCHAIN:+--keychain "$NOTARY_KEYCHAIN"} --wait
rm -rf "$appzip"
xcrun stapler staple "$app"
xcrun stapler validate "$app"

# DMG: the app plus an Applications link.
stage=$(mktemp -d)
cp -R "$app" "$stage/"
ln -s /Applications "$stage/Applications"
hdiutil create -volname "TERYON $version" -srcfolder "$stage" -ov -format UDZO "$dmg"
rm -rf "$stage"
codesign --force --timestamp --sign "$APP_ID" "$dmg"
xcrun notarytool submit "$dmg" --keychain-profile "$PROFILE" ${NOTARY_KEYCHAIN:+--keychain "$NOTARY_KEYCHAIN"} --wait
xcrun stapler staple "$dmg"

if [ -z "$SKIP_PKG" ]; then
  # PKG: installs TERYON.app into /Applications.
  pkgbuild --component "$app" --install-location /Applications --sign "$PKG_ID" "$pkg"
  xcrun notarytool submit "$pkg" --keychain-profile "$PROFILE" ${NOTARY_KEYCHAIN:+--keychain "$NOTARY_KEYCHAIN"} --wait
  xcrun stapler staple "$pkg"
fi

if [ -n "$SKIP_PKG" ]; then
  (cd dist && shasum -a 256 "TERYON-$version.dmg" > "SHA256SUMS-macos-$version")
  echo "Built $dmg"
  exit 0
fi
(cd dist && shasum -a 256 "TERYON-$version.dmg" "TERYON-$version.pkg" > "SHA256SUMS-macos-$version")
echo "Built $dmg and $pkg"
