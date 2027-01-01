#!/usr/bin/env bash
set -euo pipefail
# Build APK debug Progremer dengan tool SDK lokal (gratis). Demo/starter.
ROOT="$(cd "$(dirname "$0")" && pwd)"
SDK="${ANDROID_SDK_ROOT:-/usr/lib/android-sdk}"
PLATFORM="$SDK/platforms/android-23/android.jar"
BT="$SDK/build-tools/debian"
BUILD="$ROOT/build-manual"
mkdir -p "$BUILD/gen" "$BUILD/obj" "$BUILD/apk"
echo "[1/6] aapt package"
"$BT/aapt" package -f -m -J "$BUILD/gen" -M "$ROOT/app/src/main/AndroidManifest.xml" \
  -S "$ROOT/app/src/main/res" -A "$ROOT/app/src/main/assets" -I "$PLATFORM"
echo "[2/6] javac"
find "$ROOT/app/src/main/java" "$BUILD/gen" -name "*.java" > "$BUILD/sources.txt"
javac -source 1.8 -target 1.8 -classpath "$PLATFORM" -d "$BUILD/obj" @"$BUILD/sources.txt"
echo "[3/6] dex"
if [ -x "$BT/d8" ]; then
  "$BT/d8" --output "$BUILD/apk" "$BUILD/obj"/id/progremer/app/*.class
elif [ -f "$BT/dx.jar" ]; then
  java -jar "$BT/dx.jar" --dex --output="$BUILD/apk/classes.dex" "$BUILD/obj"
else
  echo "d8/dx tidak ditemukan" >&2; exit 1
fi
echo "[4/6] package unsigned"
"$BT/aapt" package -f -M "$ROOT/app/src/main/AndroidManifest.xml" -S "$ROOT/app/src/main/res" \
  -A "$ROOT/app/src/main/assets" -I "$PLATFORM" -F "$BUILD/Progremer-unsigned.apk" "$BUILD/apk"
echo "[5/6] align (jika ada)"
APK="$BUILD/Progremer-unsigned.apk"
if [ -x "$BT/zipalign" ]; then
  "$BT/zipalign" -f 4 "$BUILD/Progremer-unsigned.apk" "$BUILD/Progremer-aligned.apk"
  APK="$BUILD/Progremer-aligned.apk"
fi
echo "[6/6] sign debug"
KEY="$BUILD/debug.keystore"
if [ ! -f "$KEY" ]; then
  keytool -genkeypair -keystore "$KEY" -storepass android -alias androiddebugkey -keypass android \
    -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Progremer Debug,O=BOBY HRD,C=ID" >/dev/null 2>&1
fi
if [ -x "$BT/apksigner" ]; then
  "$BT/apksigner" sign --ks "$KEY" --ks-pass pass:android --key-pass pass:android --out "$BUILD/Progremer-debug.apk" "$APK"
  echo "OK: $BUILD/Progremer-debug.apk"
else
  echo "apksigner tidak ada; APK unsigned: $APK" >&2; exit 1
fi
