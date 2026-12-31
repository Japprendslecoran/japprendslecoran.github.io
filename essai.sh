#!/bin/bash
# Installe l'application sur le téléphone virtuel, l'ouvre et note ce qui se passe.
mkdir -p /tmp/obs; P=io.github.japprendslecoran.app
note() { adb exec-out screencap -p > /tmp/obs/$1.png; adb shell dumpsys activity activities | grep -m1 -E "topResumedActivity|mResumedActivity" | sed "s/^/$1 /" >> /tmp/obs/activite.txt; }
# Passe les écrans de bienvenue de Chrome, comme sur un téléphone déjà utilisé.
adb shell 'echo "chrome --disable-fre --no-first-run --no-default-browser-check" > /data/local/tmp/chrome-command-line'
adb shell am set-debug-app --persistent com.android.chrome
adb shell dumpsys package com.android.chrome | grep -m1 versionName > /tmp/obs/chrome.txt
adb install /tmp/t.apk > /tmp/obs/install.txt 2>&1
adb logcat -c
adb shell am start -W -n $P/.LauncherActivity > /tmp/obs/start.txt 2>&1
sleep 5; note 1-apres-5s; sleep 25; note 2-apres-30s
adb shell input keyevent HOME; sleep 3
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 > /dev/null 2>&1; sleep 8; note 3-reouverture
adb shell am force-stop $P; adb shell am force-stop com.android.chrome; sleep 2
adb shell monkey -p $P -c android.intent.category.LAUNCHER 1 > /dev/null 2>&1; sleep 15; note 4-apres-fermeture-complete
adb shell am force-stop $P; adb shell pm disable-user --user 0 com.android.chrome; sleep 2
adb shell am start -W -n $P/.LauncherActivity >> /tmp/obs/start.txt 2>&1; sleep 8; note 5-sans-chrome
adb logcat -d > /tmp/obs/logcat.txt
exit 0
