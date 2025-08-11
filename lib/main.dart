import 'package:flutter/material.dart';
import 'package:flutter_application_3/theme/theme.dart';
import 'package:flutter_application_3/widgets/expenses.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  ThemeMode _themeMode =
      ThemeMode.light; // or ThemeMode.system for system default onStart

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: lightTheme,
      darkTheme: darkTheme,

      home: Expenses(toggleTheme: toggleTheme),
    );
  }
}
