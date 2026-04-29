import 'package:flutter/material.dart';
import '../models/fitness_data.dart';

class DetailsScreen extends StatelessWidget {
  final FitnessData? data;

  const DetailsScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Session Details")),
      body: Center(
        child: data == null
            ? const Text("No data available")
            : Card(
                elevation: 6,
                margin: const EdgeInsets.all(20),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Heart Rate: ${data!.heartRate} bpm"),
                      Text("Steps: ${data!.steps}"),
                      Text("Calories: ${data!.calories.toStringAsFixed(2)}"),
                      Text("Time: ${data!.time}"),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}