#!/usr/bin/env bash
set -euo pipefail
mkdir -p captures
adb install app/build/outputs/apk/debug/app-debug.apk
adb shell wm dismiss-keyguard || true
adb shell cmd statusbar collapse || true
adb shell input keyevent KEYCODE_HOME
adb shell wm size 1080x1920
adb shell wm density 360
adb shell am start -W -n com.econogreen.remote/com.amiri.remote.MainActivity
sleep 2
adb shell cmd statusbar collapse || true
adb shell uiautomator dump /sdcard/window.xml
adb shell cat /sdcard/window.xml > /tmp/window.xml
grep -q 'com.econogreen.remote' /tmp/window.xml
grep -q 'MENU' /tmp/window.xml
adb exec-out screencap -p > captures/remote-main.png
adb shell input swipe 540 1600 540 650 450
sleep 1
adb shell uiautomator dump /sdcard/window2.xml
adb shell cat /sdcard/window2.xml > /tmp/window2.xml
grep -q 'com.econogreen.remote' /tmp/window2.xml
adb exec-out screencap -p > captures/remote-extra.png
