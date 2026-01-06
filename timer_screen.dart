import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/study_session.dart';
import '../services/session_service.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int seconds = 1500;
  Timer? timer;
  DateTime? startTime;
  final sessionService = SessionService();

  void startTimer() {
    startTime = DateTime.now();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (seconds > 0) {
        setState(() => seconds--);
      } else {
        stopAndSave();
      }
    });
  }

  void stopAndSave() async {
    timer?.cancel();

    final endTime = DateTime.now();
    final userId = FirebaseAuth.instance.currentUser!.uid;

    final session = StudySession(
      userId: userId,
      startTime: startTime!,
      endTime: endTime,
      duration: ((endTime.difference(startTime!).inSeconds) ~/ 60),
      distractionCount: 0,
    );

    await sessionService.saveSession(session);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Session saved successfully")),
    );
  }

  String formatTime(int sec) {
    final m = sec ~/ 60;
    final s = sec % 60;
    return "$m:${s.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Focus Timer")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(formatTime(seconds),
                style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: startTimer,
              child: const Text("Start"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: stopAndSave,
              child: const Text("Stop & Save"),
            ),
          ],
        ),
      ),
    );
  }
}
