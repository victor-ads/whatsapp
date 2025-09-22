import 'package:flutter/material.dart';

class CallsPage extends StatelessWidget {
  const CallsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.blue,
            child: Icon(Icons.phone, color: Colors.white),
          ),
          title: Text("Caller ${index + 1}"),
          subtitle: const Text("Yesterday, 8:30 PM"),
          trailing: Icon(
            index.isEven ? Icons.call_made : Icons.call_received,
            color: index.isEven ? Colors.green : Colors.red,
          ),
        );
      },
    );
  }
}
