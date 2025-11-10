// lib/main.dart
import 'package:flutter/material.dart';

import 'gallery_access.dart';
import 'camera_access.dart';
import 'background_local_notification.dart';
import 'restrict_landsacape_mode.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Feature Switcher',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  void _push(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    final examples = [
      {'title': 'Gallery Access', 'page': GalleryAccess()}, // removed const
      {'title': 'Camera Access', 'page': CameraAccess()}, // removed const
      {
        'title': 'Background Local Notification',
        'page': HomePage(title: 'Notification Demo'), // removed const
      },
      {
        'title': 'Restrict Landscape Mode',
        'page': OrientationLockScreen(), // removed const
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Feature Menu'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        itemCount: examples.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = examples[index];
          return ListTile(
            title: Text(item['title'] as String),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _push(context, item['page'] as Widget),
          );
        },
      ),
    );
  }
}
