import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/book.dart';

class AddEditBookScreen extends StatefulWidget {
  final Book? book;

  const AddEditBookScreen({super.key, this.book});

  @override
  State<AddEditBookScreen> createState() => _AddEditBookScreenState();
}

class _AddEditBookScreenState extends State<AddEditBookScreen> {
  final titleController = TextEditingController();
  final authorController = TextEditingController();
  final categoryController = TextEditingController();
  final imageController = TextEditingController();
  final descriptionController = TextEditingController();

  final DBHelper db = DBHelper();

  @override
  void initState() {
    super.initState();

    // JIKA EDIT BUKU
    if (widget.book != null) {
      titleController.text = widget.book!.title;
      authorController.text = widget.book!.author;
      categoryController.text = widget.book!.category;
      imageController.text = widget.book!.image;
      descriptionController.text = widget.book!.description;
    }
  }

  Future<void> saveBook() async {
    if (widget.book == null) {
      // TAMBAH BUKU
      await db.insertBook(
        Book(
          title: titleController.text,
          author: authorController.text,
          category: categoryController.text,
          image: imageController.text,
          description: descriptionController.text,
        ),
      );
    } else {
      // UPDATE BUKU
      await db.updateBook(
        Book(
          id: widget.book!.id,
          title: titleController.text,
          author: authorController.text,
          category: categoryController.text,
          image: imageController.text,
          description: descriptionController.text,
        ),
      );
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book == null
            ? "Tambah Buku"
            : "Edit Buku"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Judul Buku",
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: authorController,
              decoration: const InputDecoration(
                labelText: "Penulis",
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: categoryController,
              decoration: const InputDecoration(
                labelText: "Kategori",
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: imageController,
              decoration: const InputDecoration(
                labelText: "Path Gambar (assets/images/...)",
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Deskripsi",
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: saveBook,
                child: const Text("Simpan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
