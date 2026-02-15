import 'package:flutter/material.dart';
import 'package:knowledge_track/screens/stats_screen.dart'; // Import to enable navigation to Stats

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          children: [
            // Settings icon at the top right
            const Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.all(10.0),
                child: Icon(Icons.settings, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 20),
            
            // Profile image section
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage("images/aaaa.png"), // Using your asset image
              ),
            ),
            
            // User name display
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Text(
                  "Arya Muller",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 30),
            
            // Navigation buttons with specific tab indices
            _navButton(context, "STATS", const StatsScreen(initialTab: 0)),
            _navButton(context, "ACHIEVEMENTS", const StatsScreen(initialTab: 1)),
            _navButton(context, "ACTIVITY", const StatsScreen(initialTab: 2)),
          ],
        ),
      ),
    );
  }

  // Reusable button widget for navigation
  Widget _navButton(BuildContext context, String title, Widget nextScreen) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF336699), // Button color
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () {
          // Navigate to the selected screen
          Navigator.push(context, MaterialPageRoute(builder: (context) => nextScreen));
        },
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white, 
            fontWeight: FontWeight.bold, 
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}