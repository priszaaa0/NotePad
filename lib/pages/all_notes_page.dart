import 'package:flutter/material.dart';
import '../models/note.dart';
import '../widgets/search_bar_widget.dart';

class AllNotesPage extends StatefulWidget {
  final VoidCallback refresh;
  const AllNotesPage({super.key, required this.refresh});

  @override
  State<AllNotesPage> createState() => _AllNotesPageState();
}

class _AllNotesPageState extends State<AllNotesPage> {
  bool isSelecting = false;
  Set<int> selectedNotes = {};

  void toggleSelectMode() {
    setState(() {
      isSelecting = !isSelecting;
      selectedNotes.clear();
    });
  }

  void toggleSelectAll() {
    setState(() {
      if (selectedNotes.length == notes.length) {
        selectedNotes.clear();
      } else {
        selectedNotes = Set.from(List.generate(notes.length, (i) => i));
      }
    });
  }

  void deleteSelected() {
    setState(() {
      notes.removeWhere((note) => selectedNotes.contains(notes.indexOf(note)));
      selectedNotes.clear();
      isSelecting = false;
    });
    widget.refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SearchBarWidget(hintText: "Search Note"),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("All Notes",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown)),
              Row(
                children: [
                  if (isSelecting)
                    TextButton(
                      onPressed: toggleSelectAll,
                      child: Text(
                        selectedNotes.length == notes.length
                            ? "Batal Pilih Semua"
                            : "Pilih Semua",
                        style: const TextStyle(color: Colors.brown),
                      ),
                    ),
                  TextButton(
                    onPressed: toggleSelectMode,
                    child: Text(
                      isSelecting ? "Selesai" : "Pilih",
                      style: const TextStyle(color: Colors.brown),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (isSelecting && selectedNotes.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: deleteSelected,
              icon: const Icon(Icons.delete, color: Colors.white),
              label: const Text("Hapus yang dipilih",
                  style: TextStyle(color: Colors.white)),
            ),
          ),
        Expanded(
          child: ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              final isChecked = selectedNotes.contains(index);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: isSelecting
                      ? Checkbox(
                          value: isChecked,
                          onChanged: (val) {
                            setState(() {
                              if (val == true) {
                                selectedNotes.add(index);
                              } else {
                                selectedNotes.remove(index);
                              }
                            });
                          },
                        )
                      : null,
                  title: Text(note.title,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      note.content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  trailing: !isSelecting
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit,
                                  color: Colors.blueGrey),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: Icon(
                                note.isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: Colors.pink,
                              ),
                              onPressed: () {
                                setState(() {
                                  note.isFavorite = !note.isFavorite;
                                });
                                widget.refresh();
                              },
                            ),
                            IconButton(
                              icon: Icon(
                                note.isArchived
                                    ? Icons.archive
                                    : Icons.archive_outlined,
                                color: Colors.teal,
                              ),
                              onPressed: () {
                                setState(() {
                                  note.isArchived = !note.isArchived;
                                });
                                widget.refresh();
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  notes.removeAt(index);
                                });
                                widget.refresh();
                              },
                            ),
                          ],
                        )
                      : null,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
