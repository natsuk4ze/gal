import 'package:flutter/foundation.dart';
import 'package:gal/src/gal_exception.dart';
import 'package:gal/src/gal_platform_interface.dart';

/// Saves images and videos to the gallery.
///
/// See: [README](https://github.com/natsuk4ze/gal#readme)
/// and [DeepWiki](https://deepwiki.com/natsuk4ze/gal)
@immutable
abstract final class Gal {
  /// Saves the video at [path] to the gallery.
  ///
  /// [path] must include the file extension.
  /// ```dart
  /// await Gal.putVideo('${Directory.systemTemp.path}/video.mp4');
  /// ```
  ///
  /// {@template gal.put.album}
  /// Saves to [album], which is created if it does not exist.
  /// {@endtemplate}
  /// On Android, videos in an album go in `Pictures/`, with the images.
  ///
  /// {@template gal.put.permission}
  /// Requests permission first if the app does not have it, so
  /// [requestPermission] is not needed beforehand.
  /// Throws a [GalException] on failure.
  /// {@endtemplate}
  ///
  /// The OS must support the file type and the video codec, or
  /// [GalExceptionType.notSupportedFormat] is thrown. Android and Windows do
  /// not check the format, but Android 10 and later need a known video
  /// extension.
  static Future<void> putVideo(String path, {String? album}) async =>
      GalPlatform.instance.putVideo(path, album: album);

  /// Saves the image at [path] to the gallery.
  ///
  /// [path] must include the file extension.
  /// ```dart
  /// await Gal.putImage('${Directory.systemTemp.path}/image.jpg');
  /// ```
  ///
  /// {@macro gal.put.album}
  ///
  /// {@macro gal.put.permission}
  ///
  /// The OS must support the file type, or
  /// [GalExceptionType.notSupportedFormat] is thrown. Android and Windows do
  /// not check the format, but Android 10 and later need a known image
  /// extension.
  static Future<void> putImage(String path, {String? album}) async =>
      GalPlatform.instance.putImage(path, album: album);

  /// Saves the image in [bytes] to the gallery.
  ///
  /// [name] is the file name without the extension. The extension is
  /// detected from [bytes], so it may differ from the original file.
  /// Prefer [putImage] for uncommon formats such as camera RAW.
  /// ```dart
  /// await Gal.putImageBytes(bytes, name: 'photo');
  /// ```
  ///
  /// {@macro gal.put.album}
  ///
  /// {@macro gal.put.permission}
  ///
  /// The OS must support the image format, or
  /// [GalExceptionType.notSupportedFormat] is thrown.
  static Future<void> putImageBytes(
    Uint8List bytes, {
    String? album,
    String name = 'image',
  }) async =>
      GalPlatform.instance.putImageBytes(bytes, album: album, name: name);

  /// Opens the gallery app.
  ///
  /// On Android, the user may be asked to choose an app.
  static Future<void> open() async => GalPlatform.instance.open();

  /// Checks whether the app has permission to save to the gallery.
  ///
  /// Set [toAlbum] for saving to an album.
  ///
  /// Always true on Windows, on Android API 30 and later, and on Android
  /// API 29 without [toAlbum].
  ///
  /// With [toAlbum] on iOS 14 and later and on macOS, limited access also
  /// counts. Then albums created by the user or other apps cannot be found,
  /// so saving to one of them creates a new album with the same name.
  static Future<bool> hasPermission({bool toAlbum = false}) async =>
      GalPlatform.instance.hasPermission(toAlbum: toAlbum);

  /// Requests permission to save to the gallery, and returns whether it is
  /// granted.
  ///
  /// Set [toAlbum] for saving to an album.
  ///
  /// No dialog is shown if the app already has permission. On iOS and macOS,
  /// the dialog is shown only once, and after the user denies it, only the
  /// system settings can change it. On Android API 24 to 28, and on API 29
  /// with [toAlbum], it is shown each time until the user selects
  /// "Don't ask again".
  ///
  /// See [hasPermission] for when it is always true and for limited access.
  static Future<bool> requestPermission({bool toAlbum = false}) async =>
      GalPlatform.instance.requestPermission(toAlbum: toAlbum);
}
