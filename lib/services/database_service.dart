import 'package:firebase_database/firebase_database.dart';

class DatabaseService {
  // Firebase Database instance with explicit URL
  final FirebaseDatabase _database = FirebaseDatabase.instanceFor(
    app: FirebaseDatabase.instance.app,
    databaseURL: 'https://smartroommonitor-27b95-default-rtdb.asia-southeast1.firebasedatabase.app/',
  );

  // Get sensor data in real-time
  Stream<String> getSensorData(String sensorName) {
    return _database
        .ref('sensors/$sensorName')
        .onValue
        .map((event) {
      return event.snapshot.value?.toString() ?? '0';
    });
  }

  // Get actuator status in real-time
  Stream<bool> getActuatorStatus(String actuatorName) {
    return _database
        .ref('actuators/$actuatorName')
        .onValue
        .map((event) {
      return event.snapshot.value == true;
    });
  }

  // Set actuator status
  Future<void> setActuatorStatus(String actuatorName, bool status) async {
    await _database
        .ref('actuators/$actuatorName')
        .set(status);
  }
}