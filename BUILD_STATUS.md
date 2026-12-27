# Build and validation status

Last checked: 2026-12-28

## Completed in the current source workspace

- Updated Android target SDK from 30 to 34; minimum SDK remains 28 (Android 9), compile SDK 35.
- Removed the duplicate `<uses-sdk>` declaration and added the Android 14 data-sync foreground-service declaration.
- Renamed the displayed application to **Videos Cutter Pro**, matching this repository.
- Replaced the free-trial/VIP prompt with a Buy Me a Coffee button on the home screen.
- Removed the ads icon from the home screen and removed the ads toggle from Settings.
- Added Buy Me a Coffee and Contact Us (`pointtech91@gmail.com`) entries to Settings.
- Expanded the launcher splash screen with the app logo, app name, developer copyright, love/support messages, and a coffee button. It is scheduled for 7 seconds on each app launch.
- Centralized the temporary support URL in `Base.COFFEE_URL`: `https://example.com/buy-me-a-coffee`.
- Parsed all project XML files successfully.
- Static checks confirmed that the removed trial/ads UI is no longer referenced by the home/settings screens and that the required support strings exist.

## Not yet verified

- A complete Android Gradle build and APK installation test have not yet been completed.
- Java source parsing was checked, but full compilation requires Android SDK framework classes and Gradle.
- The source archive does not include `libffmpeg.so` for any ABI. Export/processing will report the missing runtime until a legally redistributable Android FFmpeg build is added under `app/src/main/jniLibs/<abi>/libffmpeg.so`.
- The GitHub repository currently contains the Gradle configuration, manifest, workflow, and documentation, but the Java source tree and drawable/resource files are not yet present. The complete source tree must be synchronized before the Actions build can produce an APK.

## CI

The workflow is configured to build `:app:assembleDebug` using JDK 17, Gradle 8.9, and Android SDK 35, then upload the debug APK as an artifact.
