import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
import 'home_screen.dart';

void main() {
  runApp(const EventKitApp());
}

class EventKitApp extends StatelessWidget {
  const EventKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EventKit',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
