class VMaxDeviceInfo {
  final String deviceId;
  final String deviceName;
  final String deviceModel;
  final String platform;
  final String osVersion;
  final String appVersion;
  final String? fcmToken;

  const VMaxDeviceInfo({
    required this.deviceId,
    required this.deviceName,
    required this.deviceModel,
    required this.platform,
    required this.osVersion,
    required this.appVersion,
    this.fcmToken,
  });

  Map<String, dynamic> toMap() => {
    'device_id': deviceId,
    'device_name': deviceName,
    'device_model': deviceModel,
    'platform': platform,
    'os_version': osVersion,
    'app_version': appVersion,
    'fcm_token': fcmToken,
  };
}
