import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const IbopeApp());
}

class IbopeApp extends StatelessWidget {
  const IbopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'i-bope',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF6B6B)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}