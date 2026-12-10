#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if [[ "$(uname -m)" != "x86_64" ]]; then
    echo "This script currently builds the x86_64 Linux AppImage." >&2
    exit 1
fi

if [[ -n "${JAVA_HOME:-}" ]]; then
    JAVAC="$JAVA_HOME/bin/javac"
    JPACKAGE="$JAVA_HOME/bin/jpackage"
else
    JAVAC="$(command -v javac || true)"
    JPACKAGE="$(command -v jpackage || true)"
fi

if [[ ! -x "$JAVAC" || ! -x "$JPACKAGE" ]]; then
    echo "A JDK 21 installation with javac and jpackage is required; set JAVA_HOME." >&2
    exit 1
fi
if ! "$JAVAC" -version 2>&1 | grep -Eq '^javac 21\.'; then
    echo "JAVA_HOME must point to JDK 21." >&2
    exit 1
fi

APPIMAGETOOL="${APPIMAGETOOL:-appimagetool}"
if ! command -v "$APPIMAGETOOL" >/dev/null 2>&1; then
    echo "appimagetool was not found. Install AppImageKit and add it to PATH." >&2
    exit 1
fi

APP_IMAGE_NAME="MagicCube3D"
APP_IMAGE_DIR="build/linux-appimage"
INPUT_DIR="$APP_IMAGE_DIR/input"
JPACKAGE_DIR="$APP_IMAGE_DIR/jpackage"
APP_DIR="$APP_IMAGE_DIR/AppDir"
OUTPUT="$ROOT_DIR/build/installer/MagicCube3D-x86_64.AppImage"
JAR="magiccube3d-1.0-SNAPSHOT.jar"
ICON="src/main/resources/com/univasf/magiccube3d/icons/icon.png"

./mvnw clean package

rm -rf "$INPUT_DIR" "$JPACKAGE_DIR" "$APP_DIR"
mkdir -p "$INPUT_DIR" "$JPACKAGE_DIR" "$APP_DIR/usr/lib/magiccube3d" "$APP_DIR/usr/share/applications" "$APP_DIR/usr/share/icons/hicolor/256x256/apps"
cp "target/$JAR" "$INPUT_DIR/$JAR"

"$JPACKAGE" \
    --type app-image \
    --name "$APP_IMAGE_NAME" \
    --input "$INPUT_DIR" \
    --main-jar "$JAR" \
    --main-class com.univasf.magiccube3d.PackagedAppLauncher \
    --icon "$ICON" \
    --dest "$JPACKAGE_DIR"

cp -a "$JPACKAGE_DIR/$APP_IMAGE_NAME/." "$APP_DIR/usr/lib/magiccube3d/"
cp packaging/linux/AppRun "$APP_DIR/AppRun"
chmod +x "$APP_DIR/AppRun"
cp packaging/linux/magiccube3d.desktop "$APP_DIR/magiccube3d.desktop"
cp "$ICON" "$APP_DIR/magiccube3d.png"
cp "$APP_DIR/magiccube3d.desktop" "$APP_DIR/usr/share/applications/"
cp "$ICON" "$APP_DIR/usr/share/icons/hicolor/256x256/apps/magiccube3d.png"
mkdir -p "$(dirname "$OUTPUT")"

"$APPIMAGETOOL" "$APP_DIR" "$OUTPUT"
echo "AppImage created at $OUTPUT."
