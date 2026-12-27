# Videos Cutter Pro

Offline Android video editing application, package `com.karam.videocutter`.

## Project configuration

- Minimum Android version: Android 9 (API 28)
- Compile SDK: 35
- Target SDK: 34
- Language: Java 8
- Arabic and English string resources are included.

## Build

Requirements: JDK 17, Gradle 8.9, Android SDK Platform 35, and Android Build Tools 35.0.0.

```bash
gradle --no-daemon :app:assembleDebug
```

The debug APK is written to `app/build/outputs/apk/debug/app-debug.apk`. GitHub Actions is configured to run the same build and upload the APK artifact on pushes, pull requests, or manual dispatch.

## Important FFmpeg dependency

The supplied source archive does not include the native FFmpeg library expected by `Exporter`. Required ABI locations are:

- `app/src/main/jniLibs/arm64-v8a/libffmpeg.so`
- `app/src/main/jniLibs/armeabi-v7a/libffmpeg.so`

No placeholder or unverified binary is included. Add a compatible Android FFmpeg build only after verifying its origin, ABI compatibility, and redistribution license. Until then, media export/processing cannot be considered operational.

## Validation

See [BUILD_STATUS.md](BUILD_STATUS.md) for completed source checks and outstanding build/runtime validation. Command-generation smoke tests are not a substitute for running FFmpeg against real media or installing the APK on devices.

Do not commit signing keys, passwords, API keys, or release credentials.
