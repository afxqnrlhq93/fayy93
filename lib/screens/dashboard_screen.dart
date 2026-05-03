import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/database_service.dart';
import '../widgets/sensor_card.dart';
import '../widgets/actuator_card.dart';
import 'login_screen.dart';
import 'academic_integrity_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Services
  final AuthService authService = AuthService();
  final DatabaseService databaseService = DatabaseService();

  // Sensor values
  String temperature = '0';
  String humidity = '0';
  String light = '0';
  String gas = '0';

  // Actuator values
  bool relayStatus = false;
  bool buzzerStatus = false;

  @override
  void initState() {
    super.initState();
    listenToSensorData();
  }

  // Listen to real-time sensor data
  void listenToSensorData() {
    // Listen to temperature
    databaseService.getSensorData('temperature').listen((value) {
      setState(() {
        temperature = value;
      });
    });

    // Listen to humidity
    databaseService.getSensorData('humidity').listen((value) {
      setState(() {
        humidity = value;
      });
    });

    // Listen to light
    databaseService.getSensorData('light').listen((value) {
      setState(() {
        light = value;
      });
    });

    // Listen to gas
    databaseService.getSensorData('gas').listen((value) {
      setState(() {
        gas = value;
      });
    });

    // Listen to relay status
    databaseService.getActuatorStatus('relay').listen((value) {
      setState(() {
        relayStatus = value;
      });
    });

    // Listen to buzzer status
    databaseService.getActuatorStatus('buzzer').listen((value) {
      setState(() {
        buzzerStatus = value;
      });
    });
  }

  // Logout function
  void logout() async {
    await authService.logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Room Monitor'),
        actions: [
          // Profile button
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
          ),

          // Academic Integrity button
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AcademicIntegrityScreen(),
                ),
              );
            },
          ),

          // Logout button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: logout,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Room image at top
            Image.asset(
              'assets/images/room.jpg',
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sensor section title
                  const Text(
                    'Sensor Readings',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Temperature card
                  SensorCard(
                    title: 'Temperature',
                    value: '$temperature °C',
                    icon: Icons.thermostat,
                  ),
                  const SizedBox(height: 8),

                  // Humidity card
                  SensorCard(
                    title: 'Humidity',
                    value: '$humidity %',
                    icon: Icons.water_drop,
                  ),
                  const SizedBox(height: 8),

                  // Light card
                  SensorCard(
                    title: 'Light',
                    value: '$light lux',
                    icon: Icons.light_mode,
                  ),
                  const SizedBox(height: 8),

                  // Gas card
                  SensorCard(
                    title: 'Gas',
                    value: gas,
                    icon: Icons.air,
                  ),
                  const SizedBox(height: 20),

                  // Actuator section title
                  const Text(
                    'Actuator Controls',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Relay card to control LED
                  ActuatorCard(
                    title: 'LED (Relay)',
                    status: relayStatus,
                    icon: Icons.lightbulb,
                    onToggle: (value) {
                      databaseService.setActuatorStatus('relay', value);
                    },
                  ),
                  const SizedBox(height: 8),

                  // Buzzer card
                  ActuatorCard(
                    title: 'Buzzer',
                    status: buzzerStatus,
                    icon: Icons.notifications_active,
                    onToggle: (value) {
                      databaseService.setActuatorStatus('buzzer', value);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}