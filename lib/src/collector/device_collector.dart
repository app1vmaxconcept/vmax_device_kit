import 'package:android_id/android_id.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:vmax_device_kit/src/models/vmax_device_info.dart';

class DeviceCollector {
  final DeviceInfoPlugin _deviceInfoPlugin;

  DeviceCollector({DeviceInfoPlugin? deviceInfoPlugin})
    : _deviceInfoPlugin = deviceInfoPlugin ?? DeviceInfoPlugin();

  Future<VMaxDeviceInfo> collect({String? customFcmToken}) async {
    String appVersion = '1.0.0';
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      appVersion = '${packageInfo.version}+${packageInfo.buildNumber}';
    } catch (e) {
      debugPrint('[VMaxDeviceKit] Failed to get package info: $e');
    }

    final fcmToken = customFcmToken ?? await _getFcmToken();

    String deviceId = 'unknown';
    String deviceName = 'unknown';
    String deviceModel = 'unknown';
    String platform = defaultTargetPlatform.name.toLowerCase();
    String osVersion = 'unknown';

    try {
      if (kIsWeb) {
        final webInfo = await _deviceInfoPlugin.webBrowserInfo;
        deviceId = webInfo.userAgent ?? 'web_user_agent';
        deviceName = webInfo.browserName.name;
        deviceModel = webInfo.platform ?? 'web';
        osVersion = webInfo.appVersion ?? 'unknown';
      } else if (defaultTargetPlatform == TargetPlatform.android) {
        final androidInfo = await _deviceInfoPlugin.androidInfo;
        final androidIdPlugin = const AndroidId();
        final brand = androidInfo.brand.trim();
        final rawModel = androidInfo.model.trim();

        deviceId = await androidIdPlugin.getId() ?? 'unknown';
        deviceName = androidInfo.name.isNotEmpty
            ? androidInfo.name
            : '${androidInfo.brand} ${androidInfo.model}';
        deviceModel = rawModel.toLowerCase().startsWith(brand.toLowerCase())
            ? rawModel
            : '$brand $rawModel';
        osVersion =
            'Android ${androidInfo.version.release} (SDK ${androidInfo.version.sdkInt})';
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        final iosInfo = await _deviceInfoPlugin.iosInfo;
        deviceId = iosInfo.identifierForVendor ?? 'unknown';
        deviceName = iosInfo.name;
        deviceModel = iosInfo.utsname.machine;
        osVersion = 'iOS ${iosInfo.systemVersion}';
      } else if (defaultTargetPlatform == TargetPlatform.windows) {
        final windowInfo = await _deviceInfoPlugin.windowsInfo;
        deviceId = windowInfo.deviceId;
        deviceName = windowInfo.computerName;
        deviceModel = windowInfo.productName;
        osVersion = windowInfo.displayVersion;
      }
    } catch (e) {
      debugPrint('[VMaxDeviceKit] Failed to get device hardware info: $e');
    }

    return VMaxDeviceInfo(
      deviceId: deviceId,
      deviceName: deviceName,
      deviceModel: deviceModel,
      platform: platform,
      osVersion: osVersion,
      appVersion: appVersion,
      fcmToken: fcmToken,
    );
  }

  Future<String?> _getFcmToken() async {
    try {
      return await FirebaseMessaging.instance.getToken();
    } catch (e) {
      return null;
    }
  }
}
