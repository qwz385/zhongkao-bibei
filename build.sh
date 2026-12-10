#!/bin/bash
# 中考必备 build script (no Gradle)
# Requires: JDK 17, Android SDK platform android-34 + build-tools 34.0.0
# Env: JAVA_HOME, ANDROID_HOME (or BT / AJAR to override tool paths)
# Signing: KEYSTORE + KEYSTORE_PASSWORD, else a local debug.keystore is generated
set -e
cd "$(dirname "$0")"
BT=${BT:-$ANDROID_HOME/build-tools/34.0.0}
AJAR=${AJAR:-$ANDROID_HOME/platforms/android-34/android.jar}
export PATH=${JAVA_HOME:+$JAVA_HOME/bin:}$PATH

rm -rf build
mkdir -p build/src/com/muse/zhongkao build/assets build/res/drawable build/gen build/classes build/dex
cp AndroidManifest.xml build/
cp MainActivity.java build/src/com/muse/zhongkao/
cp index.html build/assets/
cp ic_launcher.png build/res/drawable/

$BT/aapt2 compile --dir build/res -o build/res.zip
$BT/aapt2 link -o build/app-unsigned.apk -I "$AJAR" \
  --manifest build/AndroidManifest.xml build/res.zip \
  -A build/assets --java build/gen \
  --min-sdk-version 24 --target-sdk-version 34
javac -source 8 -target 8 -bootclasspath "$AJAR" -d build/classes \
  $(find build/src build/gen -name '*.java')
$BT/d8 --lib "$AJAR" --output build/dex $(find build/classes -name '*.class')
(cd build/dex && zip -q ../app-unsigned.apk classes.dex)
$BT/zipalign -f -p 4 build/app-unsigned.apk build/app-aligned.apk

KS=${KEYSTORE:-./debug.keystore}
PW=${KEYSTORE_PASSWORD:-android}
if [ ! -f "$KS" ]; then
  keytool -genkeypair -keystore "$KS" -alias zhongkao -keyalg RSA -keysize 2048 \
    -validity 10000 -storepass "$PW" -keypass "$PW" -dname "CN=zhongkao-bibei"
fi
$BT/apksigner sign --ks "$KS" --ks-pass pass:"$PW" --key-pass pass:"$PW" \
  --out zhongkao-bibei.apk build/app-aligned.apk
$BT/apksigner verify zhongkao-bibei.apk
echo "BUILD OK: zhongkao-bibei.apk"
