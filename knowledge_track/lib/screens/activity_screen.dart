import 'package:flutter/material.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> items = [
      {"t": "Earned Gold Certification", "s": "May 1, 2022 • 5/5 Correct"},
      {"t": "Completed Drive-Thru", "s": "May 1, 2022 • 5/10 Correct"},
      {"t": "Earned Bronze in Drive-Thru", "s": "May 1, 2022 • 8/10 Correct"},
      {"t": "Completed Pre-Test", "s": "May 1, 2022 • 5/7 Correct"},
      {"t": "Completed Pre-Test", "s": "May 1, 2022 • 5/7 Correct"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: items.length,
      itemBuilder: (context, index) {
        bool isLastTwo = index >= items.length - 2;
        return ListTile(
          leading: Icon(isLastTwo ? Icons.check_circle : Icons.circle_outlined, color: Colors.grey, size: 30),
          title: Text(items[index]['t']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          subtitle: Text(items[index]['s']!, style: const TextStyle(fontSize: 12)),
        );
      },
    );
  }
}