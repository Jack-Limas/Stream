import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/fitness_stream_service.dart';
import '../models/fitness_data.dart';
import '../widgets/custom_button.dart';
import 'details_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FitnessStreamService _service = FitnessStreamService();
  bool isRunning = true;

  List<FlSpot> heartRateSpots = [];
  int index = 0;

  @override
  void initState() {
    super.initState();
    _service.start();
  }

  void toggleStream() {
    setState(() {
      if (isRunning) {
        _service.stop();
      } else {
        _service.start();
      }
      isRunning = !isRunning;
    });
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Fitness Dashboard"),
        centerTitle: true,
      ),
      body: StreamBuilder<FitnessData>(
        stream: _service.stream,
        builder: (context, snapshot) {
          final data = snapshot.data;

          if (data != null) {
            heartRateSpots.add(FlSpot(index.toDouble(), data.heartRate.toDouble()));
            index++;
          }

          return Padding(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  /// HEART RATE CHART
                  SizedBox(
                    height: 200,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(show: true),
                        titlesData: FlTitlesData(show: false),
                        borderData: FlBorderData(show: true),
                        lineBarsData: [
                          LineChartBarData(
                            spots: heartRateSpots,
                            isCurved: true,
                            barWidth: 3,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// STEPS PROGRESS
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 150,
                        height: 150,
                        child: CircularProgressIndicator(
                          value: (data?.steps ?? 0) / 100,
                          strokeWidth: 10,
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            "${data?.steps ?? 0}",
                            style: const TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          const Text("Steps"),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// CALORIES
                  Text(
                    "Calories: ${data?.calories.toStringAsFixed(2) ?? 0}",
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 20),

                  /// BUTTONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomButton(
                        text: isRunning ? "Stop" : "Start",
                        onPressed: toggleStream,
                        color: Colors.green,
                      ),
                      CustomButton(
                        text: "Details",
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailsScreen(data: data),
                            ),
                          );
                        },
                        color: Colors.purple,
                      ),
                      CustomButton(
                        text: "History",
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  HistoryScreen(history: _service.history),
                            ),
                          );
                        },
                        color: Colors.indigo,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}