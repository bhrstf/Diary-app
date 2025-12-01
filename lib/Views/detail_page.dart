import 'package:buku_diary/JsonModels/note_model.dart';
import 'package:buku_diary/Views/note_edit.dart';
import 'package:flutter/material.dart';

 // Impor halaman edit

class NoteDetailPage extends StatelessWidget {
  final NoteModel note; // Menyimpan catatan yang diterima

  NoteDetailPage({required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Catatan'),
        actions: [
          // Ikon Update
          IconButton(
            icon: Icon(Icons.edit, color: Colors.blue),
            onPressed: () {
              // Navigasi ke halaman edit catatan
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NoteEditPage(note: note), // Arahkan ke halaman edit
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Menampilkan Judul Catatan
            Text(
              note.noteTitle,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),

            // Menampilkan Konten Catatan
            Text(
              note.noteContent,
              style: TextStyle(fontSize: 18, height: 1.5), // Menambahkan jarak antar baris
            ),
            SizedBox(height: 16),

            // Menampilkan Tanggal Dibuat
            Text(
              'Dibuat pada: ${note.createdAt}',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            SizedBox(height: 16),

            // Menampilkan tombol cancel untuk kembali
            Align(
              alignment: Alignment.bottomRight,
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Kembali"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
