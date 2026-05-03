import 'package:flutter/material.dart';

class ActuatorCard extends StatelessWidget {
  // Properties
  final String title;
  final bool status;
  final IconData icon;
  final Function(bool) onToggle;

  const ActuatorCard({
    super.key,
    required this.title,
    required this.status,
    required this.icon,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Icon and title
            Row(
              children: [
                Icon(
                  icon,
                  size: 40,
                  // Green if ON, grey if OFF
                  color: status ? Colors.green : Colors.grey,
                ),
                const SizedBox(width: 16),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Show ON or OFF text
                    Text(
                      status ? 'ON' : 'OFF',
                      style: TextStyle(
                        fontSize: 14,
                        color: status ? Colors.green : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Toggle switch
            Switch(
              value: status,
              onChanged: onToggle,
            ),
          ],
        ),
      ),
    );
  }
}