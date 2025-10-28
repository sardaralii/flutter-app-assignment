import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatefulWidget {
  const MyProfileApp({super.key});
  @override
  State<MyProfileApp> createState() => _MyProfileAppState();
}

class _MyProfileAppState extends State<MyProfileApp> {
  bool _darkMode = false; // bonus toggle

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('My Profile App'),
            actions: [
              IconButton(
                tooltip: _darkMode ? 'Light mode' : 'Dark mode',
                icon: Icon(_darkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => setState(() => _darkMode = !_darkMode),
              ),
            ],
          ),
          body: const WelcomeScreen(),
        ),
      ),
    );
  }
}
