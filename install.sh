#!/usr/bin/env bash
# Install PrismTV onto an Android TV / Google TV device over ADB.
# Usage:
#   TV_HOST=192.168.1.50 ./install.sh                 # builds release APK & installs
#   TV_HOST=192.168.1.50 ./install.sh PrismTV.apk     # installs a prebuilt APK
set -euo pipefail

cd "$(dirname "$0")"
APP_ID="${LAUNCHER_APPLICATION_ID:-io.github.conradzn.prismtv}"
APK_PATH="${1:-}"

if ! command -v adb >/dev/null 2>&1; then
  echo "ERROR: adb not found in PATH. Install Android Platform Tools first." >&2
  exit 1
fi

if [ -z "$APK_PATH" ]; then
  echo "==> Building PrismTV release APK..."
  chmod +x ./gradlew
  ./gradlew --no-daemon assembleRelease
  APK_PATH="app/build/outputs/apk/release/app-release.apk"
fi

if [ ! -f "$APK_PATH" ]; then
  echo "ERROR: APK not found at $APK_PATH" >&2
  exit 1
fi

if [ -n "${TV_HOST:-}" ]; then
  echo "==> Connecting to $TV_HOST..."
  adb connect "$TV_HOST"
fi

echo "==> Installing $APK_PATH..."
adb install -r "$APK_PATH"

echo "==> Granting optional Wi-Fi SSID permission..."
adb shell pm grant "$APP_ID" android.permission.ACCESS_FINE_LOCATION 2>/dev/null || true

if [ "${SET_DEFAULT_HOME:-0}" = "1" ]; then
  echo "==> Setting PrismTV as default Home activity..."
  adb shell cmd package set-home-activity "$APP_ID/.MainActivity" 2>/dev/null || true
fi

echo "==> Launching PrismTV..."
adb shell am start -n "$APP_ID/.MainActivity"
echo "Done! Tip: Hold OK on Settings (in the top-right slide-out bar) to open PrismTV Settings and set your optional TMDB API key."
