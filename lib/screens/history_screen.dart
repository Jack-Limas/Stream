import 'package:flutter/material.dart';
import '../models/fitness_data.dart';

class HistoryScreen extends StatelessWidget {
  final List<FitnessData> history;

  const HistoryScreen({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Activity History")),
      body: ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, index) {
          final data = history[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.fitness_center),
              title: Text("Steps: ${data.steps}"),
              subtitle: Text(
                  "HR: ${data.heartRate} | Calories: ${data.calories.toStringAsFixed(2)}"),
            ),
          );
        },
      ),
    );
  }
}