import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/webview_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Fire-and-forget: locking orientation doesn't need to block the first
  // frame, it just needs to happen before the user can rotate the device.
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const DashApp());
}

class DashApp extends StatelessWidget {
  const DashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MSJPL DASH',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const WebViewScreen(),
    );
  }
}
