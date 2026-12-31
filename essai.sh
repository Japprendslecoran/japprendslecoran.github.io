#!/bin/bash
# Installe l'application sur le téléphone virtuel, l'ouvre et note ce qui se passe.
mkdir -p /tmp/obs; P=io.github.japprendslecoran.app
adb shell dumpsys package com.android.chrome | grep -m1 versionName > /tmp/obs/chrome.txt
adb install /tmp/t.apk > /tmp/obs/install.txt 2>&1
adb logcat -c
adb shell am start -W -n $P/.LauncherActivity > /tmp/obs/start.txt 2>&1
for i in 2 8 20; do sleep $i; adb exec-out screencap -p > /tmp/obs/ecran-$i.png; done
adb shell dumpsys activity activities | grep -E "Resumed|topResumed" > /tmp/obs/activite.txt
adb logcat -d > /tmp/obs/logcat.txt
exit 0
