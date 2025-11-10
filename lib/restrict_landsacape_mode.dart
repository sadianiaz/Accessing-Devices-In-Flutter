// lib/orientation_lock.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OrientationLockScreen extends StatelessWidget {
  const OrientationLockScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Restrict orientation here too, to ensure lock applies even on this page
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("Portrait Mode Only"),
      ),
      body: const Center(
        child: Text(
          "This app can't be rotated to Landscape mode.",
          style: TextStyle(color: Colors.green, fontSize: 17),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
