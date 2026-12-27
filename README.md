# Videos Cutter Pro

Videos Cutter Pro — offline Android video editing application, package `com.karam.videocutter`.

## Project status

This repository is being migrated from a one-off `aapt`/`javac` shell build to a reproducible Android Gradle project. The original Java sources and resource assets are retained in the working source package.

- Minimum Android version: Android 9 (API 28)
- Compile SDK: 35
- Target SDK: 34 (Android 15 devices remain supported)
- Language: Java 8
- Locales: Arabic and English

## Branding and support

- App display name: **Videos Cutter Pro**
- Home screen and Settings include a **Buy Me a Coffee** action.
- Contact email: `pointtech91@gmail.com`
- The coffee URL is a temporary placeholder: `https://example.com/buy-me-a-coffee`. Replace `Base.COFFEE_URL` when the final website is ready.
- The launch splash screen shows the app logo, name, developer copyright, support message, and coffee button for 7 seconds on every launch.

## Build

Requirements:
- JDK 17
- Gradle 8.9 or newer
- Android SDK Platform 35 and Android build tools

Run:

```bash
gradle --no-daemon :app:assembleDebug
```

Or:

```bash
./build.sh
```

The debug APK is written to `app/build/outputs/apk/debug/app-debug.apk`. GitHub Actions builds this APK on every push and manual workflow dispatch once the complete source tree is present.

## FFmpeg runtime dependency — outstanding

The source archive does **not** contain the native FFmpeg executable expected by `Exporter`. The app looks for:

- `app/src/main/jniLibs/arm64-v8a/libffmpeg.so`
- `app/src/main/jniLibs/armeabi-v7a/libffmpeg.so`

These files are intentionally not fabricated or downloaded blindly. Supply a compatible Android FFmpeg build, verify its origin and license, and include the required ABI(s) before expecting export tools to work. The original build notes identify an old 2018 FFmpeg package containing GPL and non-free components; do not redistribute those binaries without resolving licensing and redistribution rights.

## Security

Never commit signing keystores, passwords, API keys, or release credentials. Release signing should be configured using protected CI secrets after a user-owned signing key is created and safely backed up.
