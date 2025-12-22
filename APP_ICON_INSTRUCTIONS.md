# App Icon Update Instructions

## App Name Changed to "GenMindz" ✓

The following files have been updated:
1. ✓ Android: `android/app/src/main/AndroidManifest.xml` - Changed to "GenMindz"
2. ✓ iOS: `ios/Runner/Info.plist` - Changed to "GenMindz"
3. ✓ Main App: `lib/main.dart` - Already updated to "GenMindz"

## To Update the App Icon with logo.jpg:

### Option 1: Using flutter_launcher_icons (Recommended)

1. Add to `pubspec.yaml` under `dev_dependencies`:
```yaml
flutter_launcher_icons: ^0.13.1
```

2. Add at the end of `pubspec.yaml`:
```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/images/logo.jpg"
  adaptive_icon_background: "#FFFFFF"
  adaptive_icon_foreground: "assets/images/logo.jpg"
```

3. Run these commands:
```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

### Option 2: Manual Icon Replacement

You need to create PNG icons in these sizes and replace them:

**Android** (in `android/app/src/main/res/`):
- mipmap-mdpi/ic_launcher.png (48x48)
- mipmap-hdpi/ic_launcher.png (72x72)
- mipmap-xhdpi/ic_launcher.png (96x96)
- mipmap-xxhdpi/ic_launcher.png (144x144)
- mipmap-xxxhdpi/ic_launcher.png (192x192)

**iOS** (in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`):
- Multiple sizes from 20x20 to 1024x1024

### Quick Steps:
1. Use an online tool like https://icon.kitchen or https://appicon.co
2. Upload your `assets/images/logo.jpg`
3. Download the generated icon pack
4. Replace the icons in the respective folders
5. Rebuild the app: `flutter clean && flutter build apk --release`

## Current Status:
- ✓ App name changed to "GenMindz" on Android
- ✓ App name changed to "GenMindz" on iOS
- ⚠ App icon needs manual update (use instructions above)
