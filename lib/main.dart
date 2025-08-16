//Bismillahir Rahmanir Rahim

import 'package:flutter/material.dart';
import 'package:game/theme/app_theme.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Professional Flutter App',
      theme: AppTheme.lightTheme, // custom theme
      home: const HomeScreen(),
    );
  }
}
