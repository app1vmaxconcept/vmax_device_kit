import 'package:flutter_test/flutter_test.dart';
import 'package:vmax_device_kit/vmax_device_kit.dart';

void main() {
  test('VMaxDeviceInfo toMap contains expected keys', () {
    const info = VMaxDeviceInfo(
      deviceId: 'test_id',
      deviceName: 'Pixel 8',
      deviceModel: 'Pixel 8 Pro',
      platform: 'android',
      osVersion: 'Android 14',
      appVersion: '1.0.0+1',
      fcmToken: 'mock_fcm_token',
    );

    final map = info.toMap();

    expect(map['device_id'], 'test_id');
    expect(map['device_name'], 'Pixel 8');
    expect(map['device_model'], 'Pixel 8 Pro');
    expect(map['platform'], 'android');
    expect(map['os_version'], 'Android 14');
    expect(map['app_version'], '1.0.0+1');
    expect(map['fcm_token'], 'mock_fcm_token');
  });
}
