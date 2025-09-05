import 'package:flutter/material.dart';
import '../models/note.dart';
import '../widgets/search_bar_widget.dart';

class NewNotePage extends StatelessWidget {
  final VoidCallback onSave;
  const NewNotePage({super.key, required this.onSave});

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SearchBarWidget(hintText: "Search New Note"),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text("Tambah Note Baru",
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown)),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Judul", style: TextStyle(color: Colors.brown)),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.brown.shade50,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              const Text("Isi", style: TextStyle(color: Colors.brown)),
              TextField(
                controller: contentController,
                maxLines: 10,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.brown.shade50,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                ),
                onPressed: () {
                  if (titleController.text.isNotEmpty &&
                      contentController.text.isNotEmpty) {
                    notes.add(Note(
                        title: titleController.text,
                        content: contentController.text));
                    onSave();
                  }
                },
                child: const Text("Simpan",
                    style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        ),
      ],
    );
  }
}
