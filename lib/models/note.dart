class Note {
  String title;
  String content;
  bool isFavorite;
  bool isArchived;

  Note({
    required this.title,
    required this.content,
    this.isFavorite = false,
    this.isArchived = false,
  });
}

// List global sementara (nanti bisa pakai DB / provider)
List<Note> notes = [];
