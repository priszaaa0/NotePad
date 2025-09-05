import 'package:flutter/material.dart';
import '../models/note.dart';
import '../widgets/search_bar_widget.dart';

class ArchivedNotesPage extends StatelessWidget {
  final VoidCallback refresh;
  const ArchivedNotesPage({super.key, required this.refresh});

  @override
  Widget build(BuildContext context) {
    final archives = notes.where((n) => n.isArchived).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SearchBarWidget(hintText: "Search Archived"),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text("Archived Note",
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown)),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: archives.length,
            itemBuilder: (context, index) {
              final note = archives[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(note.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.brown)),
                  subtitle: Text(note.content,
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      note.isArchived = false;
                      refresh();
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
