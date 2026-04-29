import 'dart:async';
import 'dart:math';
import 'package:sensors_plus/sensors_plus.dart';
import '../models/fitness_data.dart';

class FitnessStreamService {
  final _controller = StreamController<FitnessData>.broadcast();
  Stream<FitnessData> get stream => _controller.stream;

  StreamSubscription? _accelerometerSubscription;

  int _steps = 0;
  double _calories = 0;
  int _heartRate = 70;

  final List<FitnessData> history = [];

  /// Threshold to detect movement
  final double movementThreshold = 12.0;

  void start() {
    _accelerometerSubscription =
        accelerometerEvents.listen((AccelerometerEvent event) {
      double totalAcceleration =
          sqrt(event.x * event.x + event.y * event.y + event.z * event.z);

      /// Detect step based on movement
      if (totalAcceleration > movementThreshold) {
        _steps++;

        /// Calories depend on steps
        _calories += 0.04;

        /// Heart rate increases with activity
        _heartRate = 70 + min(50, _steps ~/ 5);
      } else {
        /// Heart rate goes down slowly
        _heartRate = max(60, _heartRate - 1);
      }

      final data = FitnessData(
        heartRate: _heartRate,
        steps: _steps,
        calories: _calories,
        time: DateTime.now(),
      );

      history.add(data);
      _controller.add(data);
    });
  }

  void stop() {
    _accelerometerSubscription?.cancel();
  }

  void dispose() {
    _controller.close();
    _accelerometerSubscription?.cancel();
  }
}