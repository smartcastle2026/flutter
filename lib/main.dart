import 'package:flutter/material.dart';
import 'package:smartcastle/lesson20261227.dart';
import 'package:smartcastle/settings_page.dart';

// import 'package:smartcastle/menu_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SettingsPage());
  }
}
