class NoteModel {
  final int? noteId;
  String noteTitle;
  String noteContent;
  final String createdAt;

  NoteModel({
    this.noteId,
    required this.noteTitle,
    required this.noteContent,
    required this.createdAt,
  });

  // Menambahkan setter untuk properti yang ingin diubah
  set setNoteTitle(String title) {
    noteTitle = title;
  }

  set setNoteContent(String content) {
    noteContent = content;
  }

  factory NoteModel.fromMap(Map<String, dynamic> json) => NoteModel(
        noteId: json["noteId"],
        noteTitle: json["noteTitle"],
        noteContent: json["noteContent"],
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toMap() => {
        "noteId": noteId,
        "noteTitle": noteTitle,
        "noteContent": noteContent,
        "createdAt": createdAt,
      };
}
