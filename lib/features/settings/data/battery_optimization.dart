import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'battery_optimization.g.dart';

@Riverpod(keepAlive: true)
BatteryOptimization batteryOptimization(BatteryOptimizationRef ref) => const BatteryOptimization();

/// Dart-side handle to `MainActivity.kt`'s battery-optimization exemption
/// methods — added on the same `com.pypecrm.recorder/installer` channel as
/// `ApkInstaller` (see that file) rather than opening a second channel.
///
/// Why this exists: OEM battery management (common on Xiaomi/Oppo/Vivo/
/// Realme) can kill the foreground call-monitoring service outright, which
/// looks to the user like "calls not syncing" but is really "the app wasn't
/// running at all" — a different failure mode than a backend sync bug, and
/// one the backend has no visibility into. Exempting the app from Doze/App
/// Standby keeps the service alive.
class BatteryOptimization {
  const BatteryOptimization();

  static const _channel = MethodChannel('com.pypecrm.recorder/installer');

  Future<bool> isIgnoringBatteryOptimizations() async =>
      (await _channel.invokeMethod<bool>('isIgnoringBatteryOptimizations')) ?? false;

  Future<void> requestIgnoreBatteryOptimizations() =>
      _channel.invokeMethod('requestIgnoreBatteryOptimizations');
}
