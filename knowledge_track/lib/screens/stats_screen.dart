import 'package:flutter/material.dart';
import 'package:knowledge_track/screens/achievements_screen.dart';
import 'package:knowledge_track/screens/activity_screen.dart';

class StatsScreen extends StatelessWidget {
  // initialTab to decide which tab opens first
  final int initialTab; 
  
  // Constructor with default value 0 (Stats)
  const StatsScreen({super.key, this.initialTab = 0}); 

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Total tabs
      initialIndex: initialTab, // Start at selected index
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text("STATS", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          centerTitle: true,
          // TabBar view matching Figma design
          bottom: const TabBar(
            indicatorColor: Colors.blue,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            tabs: [
              Tab(text: "STATS"),
              Tab(text: "ACHIEVEMENTS"),
              Tab(text: "ACTIVITY"),
            ],
          ),
        ),
        // Switch between different screens
        body: const TabBarView(
          children: [
            _StatsTabContent(),   // Tab 1: Stats page
            AchievementsScreen(), // Tab 2: Achievements page
            ActivityScreen(),     // Tab 3: Activity page
          ],
        ),
      ),
    );
  }
}

// Internal widget for Stats tab
class _StatsTabContent extends StatelessWidget {
  const _StatsTabContent();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // 2x2 Grid for metrics cards
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
          childAspectRatio: 1.4,
          children: [
            _buildStatCard("55", "Quizzes", Icons.bolt, Colors.orange),
            _buildStatCard("#2", "Leaderboard", Icons.bar_chart, Colors.blue),
            _buildStatCard("83%", "Accuracy", Icons.check_circle, Colors.green),
            _buildStatCard("86%", "Recall", Icons.trending_up, Colors.red),
          ],
        ),
        const SizedBox(height: 30),
        const Text("STRONGEST TOPICS", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 15),
        // Topic list with progress bars
        _buildTopicTile("Food Safety", 0.28, Colors.orange, "28%", "bbb.png"),
        _buildTopicTile("Compliance Protocols", 0.35, Colors.red, "35%", "ccc.png"),
        _buildTopicTile("Social Media Policies", 0.40, Colors.deepOrange, "40%", "dddd.png"),
        const SizedBox(height: 30),
        const Text("WEAKEST TOPICS", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 15),
        _buildTopicTile("Interpersonal Communication", 0.95, Colors.green, "95%", "eeee.png"),
      ],
    );
  }

  // Build stat card with icon stack
  Widget _buildStatCard(String val, String label, IconData icon, Color col) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Stack(
        children: [
          Positioned(top: 10, left: 10, child: Icon(icon, color: col.withOpacity(0.2))),
          Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(val, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ])),
        ],
      ),
    );
  }

  // Build topic row with image and progress
  Widget _buildTopicTile(String title, double progress, Color col, String percent, String img) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8), 
            child: Image.asset("images/$img", width: 45, height: 45, fit: BoxFit.cover)
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 5),
              // Linear progress display
              LinearProgressIndicator(value: progress, backgroundColor: col.withOpacity(0.1), color: col),
            ]),
          ),
          const SizedBox(width: 10),
          Text(percent, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          const Text(" Correct", style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}