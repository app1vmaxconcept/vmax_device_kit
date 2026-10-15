library;

import 'src/collector/device_collector.dart';
import 'src/models/vmax_device_info.dart';

export 'src/models/vmax_device_info.dart';

/// [VMaxDeviceKit] a unified facade class
class VMaxDeviceKit {
  VMaxDeviceKit._();

  static final DeviceCollector _collector = DeviceCollector();
  static VMaxDeviceInfo? _cachedInfo;

  /// Extract device info to Map（include device_id, device_name, os_version, etc.）
  ///
  /// [fcmToken] optional. If already obtained externally, you can pass it directly; otherwise, it will be automatically obtained through Firebase
  /// [forceRefresh] Whether to skip memory cache and force re-read from system hardware
  static Future<Map<String, dynamic>> getDeviceMap({
    String? fcmToken,
    bool forceRefresh = false,
  }) async {
    final info = await getDeviceInfo(
      fcmToken: fcmToken,
      forceRefresh: forceRefresh,
    );
    return info.toMap();
  }

  /// Get [VMaxDeviceInfo] entity object
  ///
  /// [fcmToken] optional. If already obtained externally, you can pass it directly; otherwise, it will be automatically obtained through Firebase
  /// [forceRefresh] Whether to skip memory cache and force re-read from system hardware
  static Future<VMaxDeviceInfo> getDeviceInfo({
    String? fcmToken,
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh && _cachedInfo != null) {
      if (fcmToken != null && fcmToken != _cachedInfo!.fcmToken) {
        _cachedInfo = _cachedInfo!.copyWith(fcmToken: fcmToken);
      }
      return _cachedInfo!;
    }
    _cachedInfo = await _collector.collect(customFcmToken: fcmToken);
    return _cachedInfo!;
  }

  /// Clear memory cache
  static void clearCache() {
    _cachedInfo = null;
  }

  static Future<String> getDeviceId() async {
    final info = await getDeviceInfo();
    return info.deviceId;
  }
}
