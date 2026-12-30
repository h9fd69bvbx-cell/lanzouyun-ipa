#!/bin/sh
# Runs as last Xcode build phase. Copies the built app into two variant
# IPAs (different name/bundle id/URL/icon) embedded in the main app,
# so one CI build yields all three wrappers.
set -x
APP="$TARGET_BUILD_DIR/$WRAPPER_NAME"
OUT="$APP/Embedded"
mkdir -p "$OUT"

make_variant() {
  NAME="$1"; DISPLAY="$2"; BUNDLE="$3"; URL="$4"; ICONB64="$5"
  WORK="/tmp/variant-$NAME"
  rm -rf "$WORK"
  mkdir -p "$WORK/Payload"
  cp -R "$APP" "$WORK/Payload/$NAME.app"
  rm -rf "$WORK/Payload/$NAME.app/Embedded"
  PL="$WORK/Payload/$NAME.app/Info.plist"
  /usr/libexec/PlistBuddy -c "Set :CFBundleDisplayName $DISPLAY" "$PL"
  /usr/libexec/PlistBuddy -c "Set :CFBundleName $DISPLAY" "$PL"
  /usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier $BUNDLE" "$PL"
  /usr/libexec/PlistBuddy -c "Set :WrapperURL $URL" "$PL" || \
    /usr/libexec/PlistBuddy -c "Add :WrapperURL string $URL" "$PL"
  if [ -n "$ICONB64" ] && [ -f "$SRCROOT/$ICONB64" ]; then
    base64 -D -i "$SRCROOT/$ICONB64" -o /tmp/variant-icon-1024.png
    ICONSET="/tmp/variant-icons-$NAME/Assets.xcassets/AppIcon.appiconset"
    mkdir -p "$ICONSET"
    cp "$SRCROOT/LanzouWrapper/Assets.xcassets/AppIcon.appiconset/Contents.json" "$ICONSET/"
    cp /tmp/variant-icon-1024.png "$ICONSET/icon-1024.png"
    for s in 40 58 60 80 87 120 180; do
      sips -z $s $s /tmp/variant-icon-1024.png --out "$ICONSET/icon-$s.png" >/dev/null
    done
    xcrun actool --compile "$WORK/Payload/$NAME.app" --platform iphoneos \
      --minimum-deployment-target 15.0 --app-icon AppIcon \
      --output-partial-info-plist /tmp/variant-partial-$NAME.plist \
      "/tmp/variant-icons-$NAME/Assets.xcassets" || echo "actool failed for $NAME, keeping main icon"
  fi
  (cd "$WORK" && zip -r "$OUT/$NAME.ipa" Payload >/dev/null)
  ls -lh "$OUT/$NAME.ipa"
}

make_variant LanzouCloud "蓝奏云" com.xiaoliang.lanzoucloud "https://www.lanzou.com" "lanzoucloud-icon.png.b64"
make_variant GitHubWrapper "GitHub" com.xiaoliang.githubwrapper "https://github.com" "github-icon.png.b64"
ls -lh "$OUT"
