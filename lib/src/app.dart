import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // Ensure path is correct

class App extends StatelessWidget {
  @override
  Widget build(context) {
    return MaterialApp(
      title: 'Log Me In!',
      // The home screen now provides its own Scaffold.
      home: LoginScreen(),
    );
  }
}