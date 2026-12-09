#!/bin/bash
set -e
cd "$(dirname "$0")"
SDK=../android-sdk; BT=$SDK/build-tools/35.0.0; PLAT=$SDK/platforms/android-34/android.jar
rm -rf out && mkdir -p out/classes out/dex
$BT/aapt2 compile --dir res -o out/res.zip
$BT/aapt2 link -o out/base.apk -I $PLAT --manifest AndroidManifest.xml -A assets out/res.zip --java out/gen --min-sdk-version 22 --target-sdk-version 30
javac --release 8 -nowarn -classpath $PLAT -d out/classes $(find src out/gen -name '*.java') 2>&1 | grep -v "bootstrap\|obsolete\|warning" || true
$BT/d8 --min-api 22 --lib $PLAT --output out/dex $(find out/classes -name '*.class')
cp out/base.apk out/unsigned.apk
python3 -c "import zipfile;z=zipfile.ZipFile('out/unsigned.apk','a');z.write('out/dex/classes.dex','classes.dex');z.close()"
$BT/zipalign -f -p 4 out/unsigned.apk out/aligned.apk
[ -f ../keystore/hulk.jks ] || { mkdir -p ../keystore; keytool -genkeypair -keystore ../keystore/hulk.jks -alias hulk -keyalg RSA -keysize 2048 -validity 20000 -storepass hulk1982 -keypass hulk1982 -dname "CN=Hulk 1982 TV" >/dev/null 2>&1; }
$BT/apksigner sign --ks ../keystore/hulk.jks --ks-pass pass:hulk1982 --key-pass pass:hulk1982 --out ../HulkTV.apk out/aligned.apk
$BT/apksigner verify --print-certs ../HulkTV.apk | head -2
ls -la ../HulkTV.apk
