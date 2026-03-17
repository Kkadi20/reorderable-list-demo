import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ReorderableDemo(),
    );
  }
}

// StatefulWidget — because the list ORDER changes when user drags
class ReorderableDemo extends StatefulWidget {
  const ReorderableDemo({super.key});

  @override
  State<ReorderableDemo> createState() => _ReorderableDemoState();
}

class _ReorderableDemoState extends State<ReorderableDemo> {

  // Our list data — each item has an id and a title
  final List<Map<String, String>> _items = [
    {'id': '1', 'title': 'Morning standup meeting'},
    {'id': '2', 'title': 'Review pull requests'},
    {'id': '3', 'title': 'Write unit tests'},
    {'id': '4', 'title': 'Update documentation'},
    {'id': '5', 'title': 'Deploy to staging'},
    {'id': '6', 'title': 'Team lunch'},
    {'id': '7', 'title': 'Client demo at 3pm'},
    {'id': '8', 'title': 'End of day report'},
  ];

  // Flutter calls this when user finishes dragging
  void _onReorder(int oldIndex, int newIndex) {

    // Dragging DOWN only: Flutter counts the gap before removing
    // the item, so newIndex is off by 1 — we correct it here
    if (newIndex > oldIndex) newIndex -= 1;

    setState(() {
      final item = _items.removeAt(oldIndex); // pull out of old spot
      _items.insert(newIndex, item);           // drop into new spot
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: const Text(
          'ReorderableListView Demo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _items.length,
        onReorder: _onReorder, // connects drag interaction to our logic
        itemBuilder: (context, index) {
          final item = _items[index];

          return ListTile(
            // KEY — required so Flutter tracks which item is which
            key: ValueKey(item['id']),

            // Priority number — auto updates after every reorder
            leading: CircleAvatar(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
              child: Text('${index + 1}'),
            ),

            title: Text(item['title']!),

            // Visual hint that this item can be dragged
            trailing: const Icon(Icons.drag_handle, color: Colors.grey),
          );
        },
      ),
    );
  }
}