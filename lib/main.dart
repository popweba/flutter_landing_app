import 'package:flutter/material.dart';
import 'package:flutter_landing_app/view/home_ui.dart';

void main() {
  runApp(const FlutterLandingApp());
}

class FlutterLandingApp extends StatelessWidget {
  const FlutterLandingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Landing App',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const HomeUI(),
    );
  }
}
