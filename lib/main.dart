import 'package:flutter/material.dart';
import 'pages/all_notes_page.dart';
import 'pages/favorite_notes_page.dart';
import 'pages/archived_notes_page.dart';
import 'pages/new_note_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> menuTitles = [
    "All Notes",
    "Favorite Note",
    "Archived Note",
    "New Note",
  ];

  void goToAllNotes() {
    setState(() {
      selectedIndex = 0;
    });
  }

  @override
Widget build(BuildContext context) {
  final isMobile = MediaQuery.of(context).size.width < 600; // cek lebar layar

  return Scaffold(
    appBar: isMobile
        ? AppBar(
            backgroundColor: Colors.brown,
            title: const Text("NotePad"),
          )
        : null,

    drawer: isMobile
        ? Drawer(
            child: ListView.builder(
              itemCount: menuTitles.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(
                    index == 0
                        ? Icons.notes
                        : index == 1
                            ? Icons.favorite
                            : index == 2
                                ? Icons.archive
                                : Icons.add_circle,
                    color: selectedIndex == index ? Colors.brown : Colors.grey,
                  ),
                  title: Text(menuTitles[index]),
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                    Navigator.pop(context); // nutup drawer
                  },
                );
              },
            ),
          )
        : null,

    body: isMobile
        // HP pakai stack halaman saja
        ? IndexedStack(
            index: selectedIndex,
            children: [
              AllNotesPage(refresh: () => setState(() {})),
              FavoriteNotesPage(refresh: () => setState(() {})),
              ArchivedNotesPage(refresh: () => setState(() {})),
              NewNotePage(onSave: goToAllNotes),
            ],
          )
        // Desktop tetap pakai Row + sidebar
        : Row(
            children: [
              // Sidebar
              Container(
                width: 200,
                decoration: BoxDecoration(
                  border: Border(
                    right: BorderSide(color: Colors.brown.shade100, width: 1),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      child: const Text(
                        "NotePad",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.brown,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: menuTitles.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: Container(
                              color: selectedIndex == index
                                  ? Colors.brown.shade100
                                  : Colors.transparent,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 16, horizontal: 12),
                              child: Row(
                                children: [
                                  Icon(
                                    index == 0
                                        ? Icons.notes
                                        : index == 1
                                            ? Icons.favorite
                                            : index == 2
                                                ? Icons.archive
                                                : Icons.add_circle,
                                    color: selectedIndex == index
                                        ? Colors.brown
                                        : Colors.grey,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    menuTitles[index],
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: selectedIndex == index
                                          ? Colors.brown
                                          : Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Konten utama
              Expanded(
                child: IndexedStack(
                  index: selectedIndex,
                  children: [
                    AllNotesPage(refresh: () => setState(() {})),
                    FavoriteNotesPage(refresh: () => setState(() {})),
                    ArchivedNotesPage(refresh: () => setState(() {})),
                    NewNotePage(onSave: goToAllNotes),
                  ],
                ),
              ),
            ],
          ),

    // Floating Action Button tetap
    floatingActionButton: GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = 3;
        });
      },
      child: Image.asset(
        "assets/plus.png",
        width: 60,
        height: 60,
      ),
    ),
    floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
  );
}}