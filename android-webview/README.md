# Se-Toop HTML Android wrapper

This is a small, offline Android shell around the existing `preview/index.html`. It uses Android's built-in WebView and does not bundle Godot, a game engine, a separate JavaScript runtime, or third-party Android libraries.

The Gradle build copies `../preview/index.html` into the APK at build time, so gameplay and graphics stay in sync with the browser preview. JavaScript and local storage are enabled for the game; external URL navigation and content access are disabled. The Android status/navigation bars remain available, and their insets are applied to the WebView so the canvas and menus fit inside cutouts and system bars. Text selection and long-press browser menus are disabled because the game is touch-controlled. Android's Back key is forwarded as Escape to the game, and vibration permission is included for its haptic setting.

The Android application ID is kept stable (`com.lifelover.setoop.html`) and the update increments `versionCode` to 2 (`versionName` 1.1.0), so Android treats it as an upgrade rather than a separate app. Keep the same signing key when publishing future APK updates.

## Build

Requires JDK 17, Android SDK platform 35/build tools 35.0.0, and Gradle 8.9:

```sh
gradle --no-daemon :app:assembleDebug
```

APK output: `app/build/outputs/apk/debug/app-debug.apk`.
