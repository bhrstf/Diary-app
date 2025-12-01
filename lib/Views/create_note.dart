import 'package:buku_diary/JsonModels/note_model.dart';
import 'package:buku_diary/SQLite/sqlite.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Menambahkan import untuk DateFormat

class EmotePicker extends StatefulWidget {
  final Function(String?) onEmojiSelected;

  const EmotePicker({required this.onEmojiSelected, Key? key}) : super(key: key);

  @override
  _EmotePickerState createState() => _EmotePickerState();
}

class _EmotePickerState extends State<EmotePicker> {
  bool showEmotes = false; // Variabel untuk menampilkan emotikon

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              showEmotes = !showEmotes; // Toggle tampilan emotikon
            });
          },
          child: Align(
            alignment: Alignment.topLeft, // Posisikan di pojok kiri atas
            child: Container(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset(
                'lib/assets/sticker.png', // Ganti teks menjadi gambar
                width: 30, // Atur ukuran sesuai kebutuhan
              ),
            ),
          ),
        ),
        if (showEmotes) // Hanya menampilkan emotikon jika showEmotes == true
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: [
              '1.png', '2.png', '3.png', '4.png', '5.png', '6.png', '7.png', '8.png', '9.png', '10.png'
            ].map((imageName) {
              return GestureDetector(
                onTap: () {
                  widget.onEmojiSelected(imageName); // Memanggil callback untuk memilih emoji
                },
                child: CircleAvatar(
                  backgroundColor: Colors.grey.shade200,
                  child: Image.asset(
                    'assets/emote/$imageName', // Menampilkan gambar sesuai path
                    width: 32,
                    height: 32,
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}

class CreateNote extends StatefulWidget {
  const CreateNote({super.key});

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final title = TextEditingController();
  final content = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final db = DatabaseHelper();
  String? selectedEmoji;

  String get currentDateTime {
    // Format tanggal dan waktu saat ini
    final now = DateTime.now();
    final dateFormat = DateFormat('EEEE, dd MMMM yyyy HH:mm:ss'); // Menambahkan hari dalam format
    return dateFormat.format(now);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create note"),
        actions: [
          IconButton(
            onPressed: () {
              // Tambahkan catatan dengan emoji jika formulir valid
              if (formKey.currentState!.validate()) {
                db.createNote(NoteModel(
                  noteTitle: title.text,
                  noteContent: content.text + (selectedEmoji != null ? '\n[Emoticon]' : ''),
                  createdAt: DateTime.now().toIso8601String(),
                )).whenComplete(() {
                  Navigator.of(context).pop(true);
                });
              }
            },
            icon: const Icon(Icons.save),
          ),
        ],
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 20), // Ikon kalender
                  const SizedBox(width: 8),
                  Text(
                    "${currentDateTime.split(' ')[0]}\n${currentDateTime.split(' ')[1]} ${currentDateTime.split(' ')[2]} ${currentDateTime.split(' ')[3]}", 
                    // Format "Hari\n dd MMM yyyy"
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 10),
                  Icon(Icons.access_time, size: 20), // Ikon jam
                  const SizedBox(width: 8),
                  Text(
                    "${currentDateTime.split(' ')[4]}", // Menampilkan waktu saja
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: 8.0),  // Menambahkan jarak antara waktu dan garis
              const Divider(  // Membuat garis horizontal
                color: Colors.black,  // Warna garis
                thickness: 1.5,        // Ketebalan garis
                indent: 0,            // Jarak kiri garis
                endIndent: 0,         // Jarak kanan garis
              ),
              const SizedBox(height: 10), // Menambahkan jarak antara garis dan elemen lainnya
              // Emote Picker Section
              EmotePicker(
                onEmojiSelected: (emoji) {
                  setState(() {
                    selectedEmoji = emoji;
                  });
                },
              ),
              if (selectedEmoji != null)
                Padding(  
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Image.asset(
                    'assets/emote/$selectedEmoji', // Menampilkan gambar emote yang dipilih
                    width: 50, // Atur ukuran sesuai kebutuhan
                    height: 50,
                  ),
                ),
              TextFormField(
                controller: title,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Judul is required";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Judul",
                  labelStyle: TextStyle(color: Colors.black),  // Optional: customize label color
                  border: InputBorder.none,  // Remove the underline border
                  enabledBorder: InputBorder.none,  // Remove the border when enabled
                  focusedBorder: InputBorder.none,  // Remove the border when focused
                ),
              ),
               const SizedBox(height: 8.0),  // Menambahkan jarak antara waktu dan garis
              const Divider(  // Membuat garis horizontal
                color: Colors.black,  // Warna garis
                thickness: 1.5,        // Ketebalan garis
                indent: 0,            // Jarak kiri garis
                endIndent: 0,         // Jarak kanan garis
              ),
              TextFormField(
                controller: content,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Catatan is required";
                  }
                  return null;
                },
                decoration: const InputDecoration(
                  label: Text("Catatan"),
                   border: InputBorder.none,
                   labelStyle: TextStyle(color: Colors.black),  // Remove the underline border
                  enabledBorder: InputBorder.none,  // Remove the border when enabled
                  focusedBorder: InputBorder.none,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
