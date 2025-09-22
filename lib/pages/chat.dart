import 'package:flutter/material.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> names = [
      "Alice",
      "Bob",
      "Charlie",
      "David",
      "Emma",
      "Frank",
      "Grace",
      "Hannah",
      "Isaac",
      "Jack",
      "Kenny",
      "Lily",
    ];

    return ListView.builder(
      itemCount: names.length,
      itemBuilder: (context, index) {
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          leading: CircleAvatar(
            backgroundColor: Colors.teal,
            child: Text(
              names[index][0],
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(names[index]),
          subtitle: const Text("Hello 👋, how are you?"),
          trailing: SizedBox(
            width: 50, // ✅ ensures no overflow
            child: Column(
              mainAxisSize: MainAxisSize.min, // shrink to fit
              mainAxisAlignment: MainAxisAlignment.center, // center vertically
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text("12:30", style: TextStyle(fontSize: 12)),
                if (index.isEven)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: const BoxDecoration(
                      color: Colors.teal,
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      "2",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11, // ✅ slightly smaller
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
  