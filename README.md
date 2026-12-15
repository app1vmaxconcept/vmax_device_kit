<!--
This README describes the package. If you publish this package to pub.dev,
this README's contents appear on the landing page for your package.

For information about how to write a good package README, see the guide for
[writing package pages](https://dart.dev/tools/pub/writing-package-pages).

For general information about developing packages, see the Dart guide for
[creating packages](https://dart.dev/guides/libraries/create-packages)
and the Flutter guide for
[developing packages and plugins](https://flutter.dev/to/develop-packages).
-->

## vmax_device_kit

A lightweight Flutter package for collecting unified device information, app version, and FCM token with built-in memory caching and safe fallbacks.

## Features

- Unified device metadata collection across **Android, iOS, Web, and Windows**
- Built-in memory caching with `forceRefresh` and `clearCache()`
- Automatic FCM token retrieval via `firebase_messaging` (with optional custom `fcmToken` override)
- Safe `try-catch` fallbacks when platform or Firebase services are unavailable
- Easy serialization via `VMaxDeviceInfo.toMap()`

## Installation

Add `vmax_device_kit` to your `pubspec.yaml` via Git:

```yaml
dependencies:
  vmax_device_kit:
    git:
      url: https://github.com/app1vmaxconcept/vmax_device_kit.git
      ref: v0.0.4 # Replace with the latest release tag
```

## Usage

```dart
import 'package:vmax_device_kit/vmax_device_kit.dart';

// Get structured device info (cached automatically)
final info = await VMaxDeviceKit.getDeviceInfo();
print(info.deviceId);
print(info.deviceModel);
print(info.appVersion);

// Get device info as a Map (e.g. for API headers or payloads)
final deviceMap = await VMaxDeviceKit.getDeviceMap(
  fcmToken: 'optional_external_fcm_token',
  forceRefresh: false,
);

// Get device ID directly
final deviceId = await VMaxDeviceKit.getDeviceId();

// Clear cached info (e.g. on user logout)
VMaxDeviceKit.clearCache();
```

> **Note:** If `fcmToken` is not provided, `VMaxDeviceKit` attempts to fetch it from `FirebaseMessaging.instance.getToken()`. If Firebase is not initialized, `fcmToken` safely falls back to `null`.

## Output Fields (`toMap()`)

| Key | Type | Description |
| --- | --- | --- |
| `device_id` | `String` | Platform device identifier (`AndroidId`, `identifierForVendor`, Windows `deviceId`, or Web `userAgent`) |
| `device_name` | `String` | Device / computer / browser name |
| `device_model` | `String` | Formatted device model or platform name |
| `platform` | `String` | Target platform name |
| `os_version` | `String` | Operating system or browser version |
| `app_version` | `String` | App version in `version+buildNumber` format |
| `fcm_token` | `String?` | Firebase Cloud Messaging token (nullable) |

## License

MIT License. See [LICENSE](LICENSE) for details.