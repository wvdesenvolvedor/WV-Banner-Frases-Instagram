set -e
export JAVA_HOME=$HOME/workspace/android-build/jdk-17.0.21.1+2
export PATH=$JAVA_HOME/bin:$PATH
BT=$HOME/workspace/android-build/sdk/build-tools/34.0.0
AJAR=$HOME/workspace/android-build/sdk/platforms/android-34/android.jar
APP=$HOME/workspace/banner-frases-apk/app
OUT=$HOME/workspace/banner-frases-apk/out
rm -rf "$OUT"; mkdir -p "$OUT/compiled" "$OUT/classes" "$OUT/dex"
$BT/aapt2 compile --dir "$APP/res" -o "$OUT/compiled/res.zip"
$BT/aapt2 link -o "$OUT/unsigned.apk" -I "$AJAR" --manifest "$APP/AndroidManifest.xml" -A "$APP/assets" "$OUT/compiled/res.zip" --auto-add-overlay
javac -encoding UTF-8 -source 17 -target 17 -cp "$AJAR" -d "$OUT/classes" "$APP/src/com/wv/bannerfrases/MainActivity.java"
$BT/d8 --lib "$AJAR" --min-api 24 --output "$OUT/dex" $(find "$OUT/classes" -name '*.class')
cd "$OUT/dex" && zip -q ../unsigned.apk classes.dex && cd - >/dev/null
$BT/zipalign -f -p 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
mkdir -p "$HOME/workspace/your_files"
$BT/apksigner sign --ks "$HOME/workspace/android-build/debug.keystore" --ks-pass pass:android --key-pass pass:android --out "$HOME/workspace/your_files/WV-Banner-Frases.apk" "$OUT/aligned.apk"
echo BUILD_OK
