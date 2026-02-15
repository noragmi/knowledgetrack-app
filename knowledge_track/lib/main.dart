import 'package:flutter/material.dart';
import 'screens/profile_screen.dart'; // Import the entry screen

void main() => runApp(const KnowledgeTrack());

class KnowledgeTrack extends StatelessWidget {
  const KnowledgeTrack({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KnowledgeTrack',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        primarySwatch: Colors.blue,
      ),
      home: const ProfileScreen(), // App starts here
    );
  }
}