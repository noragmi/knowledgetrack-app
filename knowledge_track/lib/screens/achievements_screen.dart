import 'package:flutter/material.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView( // Used within TabBarView
      padding: const EdgeInsets.all(20),
      children: [
        _buildLevelCard(),
        const SizedBox(height: 25),
        const Text("MEDALS 53", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        _buildMedalsGrid(),
        const SizedBox(height: 25),
        const Text("CERTIFICATIONS 8", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        _buildCertRow(),
      ],
    );
  }

  Widget _buildLevelCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
      child: Column(
        children: [
          const ListTile(
            leading: CircleAvatar(backgroundColor: Colors.black, child: Text("2", style: TextStyle(color: Colors.white))),
            title: Text("Level 2", style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("500 Points to next level"),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: 0.7, minHeight: 10, color: Colors.orange, backgroundColor: Colors.orange.withOpacity(0.1)),
        ],
      ),
    );
  }

  Widget _buildMedalsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      children: [
        _medalItem("Gold", "24", Colors.amber),
        _medalItem("Silver", "18", Colors.blueGrey),
        _medalItem("Bronze", "11", Colors.brown),
      ],
    );
  }

  Widget _medalItem(String t, String c, Color col) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.emoji_events, color: col, size: 30),
          Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          Text(c, style: const TextStyle(color: Colors.grey, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildCertRow() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _certCard("Food Safety Protocols", "Bronze"),
          _certCard("Facilities Maintenance", "Silver"),
        ],
      ),
    );
  }

  Widget _certCard(String n, String r) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.verified, color: Colors.blue, size: 40),
          Text(n, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
          Text(r, style: const TextStyle(color: Colors.grey, fontSize: 9)),
        ],
      ),
    );
  }
}