import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StopwatchTimer(),
    );
  }
}

class StopwatchTimer extends StatefulWidget {
  const StopwatchTimer({super.key});

  @override
  State<StopwatchTimer> createState() => _StopwatchTimerState();
}

class _StopwatchTimerState extends State<StopwatchTimer> {
  Duration duration = const Duration(seconds: 0);
  Timer? repeatedFun;
  bool isRunning = false;

  void startTimer() {
    repeatedFun?.cancel();

    repeatedFun = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        duration = Duration(seconds: duration.inSeconds + 1);
      });
    });

    setState(() {
      isRunning = true;
    });
  }

  void stopTimer() {
    repeatedFun?.cancel();
    setState(() {});
  }

  void resetTimer() {
    repeatedFun?.cancel();
    setState(() {
      duration = const Duration(seconds: 0);
      isRunning = false;
    });
  }

  @override
  void dispose() {
    repeatedFun?.cancel();
    super.dispose();
  }

  Widget timeUnit(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 120,
          width: 100,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.blueGrey[800],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            value.padLeft(2, "0"),
            style: const TextStyle(fontSize: 50, color: Colors.white),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        title: const Text("StopWatch App"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                timeUnit(duration.inHours.toString(), "Hours"),
                const SizedBox(width: 15),
                timeUnit(
                  duration.inMinutes.remainder(60).toString(),
                  "Minutes",
                ),
                const SizedBox(width: 15),
                timeUnit(
                  duration.inSeconds.remainder(60).toString(),
                  "Seconds",
                ),
              ],
            ),
            const SizedBox(height: 50),
            if (!isRunning)
              ElevatedButton(
                onPressed: startTimer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                child: const Text(
                  "START",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: repeatedFun!.isActive ? stopTimer : startTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: repeatedFun!.isActive  ? Colors.orange : Colors.blue,
                    ),
                    child: Text(
                    repeatedFun!.isActive  ? "STOP" : "RESUME",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 30),
                  ElevatedButton(
                    onPressed: resetTimer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text(
                      "RESET",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
