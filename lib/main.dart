import 'package:flutter/material.dart';
import 'package:shield_pulse/presentation/pages/home_page.dart';
import 'package:shield_pulse/presentation/pages/language_page.dart';
import 'package:shield_pulse/presentation/pages/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shield Pulse VPN',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.blue[800],
        scaffoldBackgroundColor: const Color(0xFF0A0F24),
      ),
      home: const LanguagePage(),
    );
  }
}