# Build and validation status

Last checked: 2026-12-28

## Completed

- Updated target SDK to 34 while keeping minSdk 28 (Android 9) and compileSdk 35.
- Removed the duplicate `<uses-sdk>` declaration so Gradle owns SDK levels.
- Added Android 14 `FOREGROUND_SERVICE_DATA_SYNC` permission and declared the export service as `dataSync`.
- XML resources and manifest passed parser validation.
- The pure-Java FFmpeg command builder compiled with Java 8 source/target compatibility.
- Command-generation smoke tests passed for all 19 tool IDs.
- The resource generator passed Python syntax validation.

## Not yet verified

- A complete Android Gradle build and APK installation test have not been completed: this working environment has no Android SDK/Gradle installation and cannot download dependencies.
- The source archive does not include `libffmpeg.so` for any ABI. Export/processing requires a compatible, legally redistributable Android FFmpeg build at `app/src/main/jniLibs/<abi>/libffmpeg.so`.
- Command-generation tests do not prove that FFmpeg successfully processes real media.

## CI

GitHub Actions is configured to build `:app:assembleDebug` using JDK 17, Gradle 8.9, and Android SDK 35, then publish the debug APK as an artifact.
