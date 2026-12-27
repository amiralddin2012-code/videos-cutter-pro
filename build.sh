#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v gradle >/dev/null 2>&1 || {
  echo "Gradle 8.9 is required. Install Gradle 8.9 and Android SDK Platform 35." >&2
  exit 127
}
gradle --no-daemon :app:assembleDebug
printf '\nAPK: %s\n' "app/build/outputs/apk/debug/app-debug.apk"
