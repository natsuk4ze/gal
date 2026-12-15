<div align="center">

<img src="https://github.com/natsuk4ze/gal/raw/main/assets/banner.png" alt="Gal">

**Save images and videos to the photo gallery.**

Android · iOS · macOS · Windows

[![pub version](https://img.shields.io/pub/v/gal?style=flat-square&labelColor=6B1028&color=F4D3D6&label=pub)](https://pub.dev/packages/gal)
[![pub points](https://img.shields.io/pub/points/gal?style=flat-square&labelColor=6B1028&color=F4D3D6)](https://pub.dev/packages/gal/score)
[![CI](https://img.shields.io/github/actions/workflow/status/natsuk4ze/gal/ci.yml?branch=main&style=flat-square&label=CI&labelColor=6B1028&color=F4D3D6)](https://github.com/natsuk4ze/gal/actions/workflows/ci.yml)
[![license](https://img.shields.io/github/license/natsuk4ze/gal?style=flat-square&labelColor=6B1028&color=F4D3D6)](https://github.com/natsuk4ze/gal/blob/main/LICENSE)
<a href="https://deepwiki.com/natsuk4ze/gal"><picture><source srcset="https://img.shields.io/badge/Ask-DeepWiki-F4D3D6?style=flat-square&labelColor=6B1028"><img src="https://deepwiki.com/badge.svg" alt="Ask DeepWiki"></picture></a>

</div>

<br>

```dart
await Gal.putImage(path); // Save an image file
await Gal.putVideo(path); // Save a video file
```

## 🌹 Support Gal

<div align="center">

If Gal saves you time, a like, a star or a sponsorship keeps it going.

[![Like on pub.dev](https://img.shields.io/pub/likes/gal?style=for-the-badge&logo=dart&logoColor=white&label=Like%20on%20pub.dev&labelColor=6B1028&color=F4D3D6)](https://pub.dev/packages/gal)
[![Star on GitHub](https://img.shields.io/github/stars/natsuk4ze/gal?style=for-the-badge&logo=github&label=Star%20on%20GitHub&labelColor=6B1028&color=F4D3D6)](https://github.com/natsuk4ze/gal)
[![Sponsor](https://img.shields.io/badge/Sponsor-natsuk4ze-F4D3D6?style=for-the-badge&logo=githubsponsors&logoColor=white&labelColor=6B1028)](https://github.com/sponsors/natsuk4ze)

</div>

## 🌹 Highlights

- **Simple API** — One static call per save.
- **Ultra-lightweight** — A ~30 KB package with no dependencies besides Flutter.
- **Permissions built in** — Asks for access only when it needs it.
- **Typed errors** — Every failure comes with a `GalExceptionType`.

## 🌹 Platforms

<div align="center">

|             | Android | iOS | macOS | Windows | Linux |
| :---------: | :-----: | :-: | :---: | :-----: | :---: |
| **Minimum** | API 24  | 13  |  11   |   10    | Community plugin [`gal_linux`](https://pub.dev/packages/gal_linux) |

</div>

## 🌹 Demo

<div align="center">

| iOS | Android |
| :-: | :-----: |
| <img src="https://github.com/natsuk4ze/gal/raw/main/assets/ios.gif" width="260" alt="Gal on iOS"> | <img src="https://github.com/natsuk4ze/gal/raw/main/assets/android.gif" width="260" alt="Gal on Android"> |

| macOS | Windows |
| :---: | :-----: |
| <img src="https://github.com/natsuk4ze/gal/raw/main/assets/macos.gif" width="400" alt="Gal on macOS"> | <img src="https://github.com/natsuk4ze/gal/raw/main/assets/windows.gif" width="400" alt="Gal on Windows"> |

</div>

## 🌹 Getting Started

```sh
flutter pub add gal
```

Then set up each platform.

<details>
<summary><b>iOS</b></summary>
<br>

Add to `ios/Runner/Info.plist`:

```xml
<!-- Required -->
<key>NSPhotoLibraryAddUsageDescription</key>
<string>Save photos and videos to your library.</string>

<!-- Required for iOS 13 or saving to an album -->
<key>NSPhotoLibraryUsageDescription</key>
<string>Save photos and videos to an album.</string>
```

</details>

<details>
<summary><b>Android</b></summary>
<br>

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<!-- Required for API 28 and below, and for saving to an album on API 29 -->
<uses-permission
    android:name="android.permission.WRITE_EXTERNAL_STORAGE"
    android:maxSdkVersion="29" />

<!-- Required for saving to an album on API 29 -->
<application android:requestLegacyExternalStorage="true">
```

> Emulators below API 29 need an SD card. Real devices don't.

</details>

<details>
<summary><b>macOS</b></summary>
<br>

Add to `macos/Runner/Info.plist`:

```xml
<!-- Required -->
<key>NSPhotoLibraryAddUsageDescription</key>
<string>Save photos and videos to your library.</string>

<!-- Required for saving to an album -->
<key>NSPhotoLibraryUsageDescription</key>
<string>Save photos and videos to an album.</string>
```

> A [Flutter issue](https://github.com/flutter/flutter/issues/134191) can cause permission errors or crashes when running from some code editors.

</details>

<details>
<summary><b>Windows</b></summary>
<br>

Needs Windows SDK 10.0.22000 or later, which Visual Studio [set up for Flutter](https://docs.flutter.dev/platform-integration/windows/setup) already has.

</details>

## 🌹 Usage

### Save images and videos

```dart
// The path must include the extension.
await Gal.putImage('$filePath');

// The extension is detected from the bytes.
await Gal.putImageBytes(bytes, name: 'photo');

// Save to an album.
await Gal.putVideo('$filePath', album: 'My Album');

// Open the gallery app.
await Gal.open();
```

### Permissions

`put` methods ask for permission when needed. Request it yourself only to choose when the dialog appears.

```dart
final hasPermission = await Gal.hasPermission();
final granted = await Gal.requestPermission();

// For saving to an album
await Gal.hasPermission(toAlbum: true);
await Gal.requestPermission(toAlbum: true);
```

### Errors

Every error is a `GalException` with a `type`.

```dart
try {
  await Gal.putImage('$filePath');
} on GalException catch (e) {
  log(e.type.message);
}
```

| `GalExceptionType`   |
| :------------------- |
| `permissionDenied`   |
| `notEnoughSpace`     |
| `notSupportedFormat` |
| `unexpected`         |

### Testing

Native code does not run in unit tests. Wrap Gal in your own class and mock it, or replace the platform with a fake:

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:gal/gal.dart';
import 'package:gal/gal_platform_interface.dart';

final class FakeGalPlatform extends GalPlatform {
  @override
  Future<void> putImage(String path, {String? album}) async {}
}

void main() {
  setUp(() => GalPlatform.instance = FakeGalPlatform());

  test('saves the image', () => Gal.putImage('image.jpg'));
}
```

## 🌹 Resources

- [**Example**](https://github.com/natsuk4ze/gal/blob/main/example/lib/main.dart)
- [**API Reference**](https://pub.dev/documentation/gal/latest/)
- [**DeepWiki**](https://deepwiki.com/natsuk4ze/gal)
- [**Q&A**](https://github.com/natsuk4ze/gal/discussions/categories/q-a)
- [**Contributing**](https://github.com/natsuk4ze/gal/blob/main/CONTRIBUTING.md)

## 🌹 Trusted By

| Project | Stars |
| :------ | :---: |
| [**LocalSend**](https://github.com/localsend/localsend) | ![stars](https://img.shields.io/github/stars/localsend/localsend?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |
| [**Flutter Quill**](https://github.com/singerdmx/flutter-quill) | ![stars](https://img.shields.io/github/stars/singerdmx/flutter-quill?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |
| [**Moodiary**](https://github.com/ZhuJHua/moodiary) | ![stars](https://img.shields.io/github/stars/ZhuJHua/moodiary?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |
| [**Turms**](https://github.com/turms-im/turms) | ![stars](https://img.shields.io/github/stars/turms-im/turms?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |
| [**Lotti**](https://github.com/matthiasn/lotti) | ![stars](https://img.shields.io/github/stars/matthiasn/lotti?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |
| [**Pho**](https://github.com/fregie/pho) | ![stars](https://img.shields.io/github/stars/fregie/pho?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |
| [**Stream Chat**](https://github.com/GetStream/stream-chat-flutter) | ![stars](https://img.shields.io/github/stars/GetStream/stream-chat-flutter?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |
| [**Thunder**](https://github.com/thunder-app/thunder) | ![stars](https://img.shields.io/github/stars/thunder-app/thunder?style=flat-square&label=%E2%AD%90&labelColor=F4D3D6&color=6B1028) |

…and many more.

<img src="https://github.com/natsuk4ze/gal/raw/main/assets/footer.png" alt="Gal">

<br>

<div align="center">
<sub>Released under the <a href="https://github.com/natsuk4ze/gal/blob/main/LICENSE">BSD 3-Clause License</a> · Made with 🌹 by <a href="https://github.com/natsuk4ze">@natsuk4ze</a></sub>
</div>
