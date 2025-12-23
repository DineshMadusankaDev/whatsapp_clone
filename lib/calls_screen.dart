import 'package:flutter/material.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          title: const Text(
            "Kamal",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Row(
            children: const [
              Icon(
                Icons.call_received,
                color: Colors.red,
                size: 16,
              ), // Missed Call
              SizedBox(width: 5),
              Text("Yesterday, 10:20 PM"),
            ],
          ),
          trailing: const Icon(Icons.call, color: Color(0xFF075E54)),
        ),
        ListTile(
          leading: const CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          title: const Text(
            "Amma",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Row(
            children: const [
              Icon(
                Icons.call_made,
                color: Colors.green,
                size: 16,
              ), // Outgoing Call
              SizedBox(width: 5),
              Text("Yesterday, 08:15 AM"),
            ],
          ),
          trailing: const Icon(Icons.videocam, color: Color(0xFF075E54)),
        ),
      ],
    );
  }
}
