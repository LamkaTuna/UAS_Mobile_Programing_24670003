import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/book.dart';
import '../models/favorite.dart';
import '../database/db_helper.dart';

class DetailScreen extends StatelessWidget {
  final Book book;

  const DetailScreen({super.key, required this.book});

  void openWhatsApp() async {
    final url = Uri.parse("https://wa.me/6281234567890");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void openEmail() async {
    final url = Uri.parse("mailto:akmaltuna@gmail.com");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _showSaveDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Simpan ke",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _saveOption(context, "Lanjut Baca"),
              _saveOption(context, "Favorit"),
              _saveOption(context, "Baca Nanti"),
            ],
          ),
        );
      },
    );
  }

  Widget _saveOption(BuildContext context, String status) {
    return ListTile(
      leading: const Icon(Icons.bookmark),
      title: Text(status),
      onTap: () async {
        try {
          final favorite = Favorite(
            bookId: book.id!, 
            title: book.title,
            author: book.author,
            category: book.category,
            image: book.image,
            status: status,
          );

          await DBHelper().insertFavorite(favorite);
          Navigator.pop(context);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Disimpan ke "$status"'),
              backgroundColor: Colors.green,
            ),
          );
        } catch (e) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Gagal menyimpan: $e"),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: height,
            width: double.infinity,
            child: Image.asset(
              book.image,
              fit: BoxFit.cover,
            ),
          ),

          Container(
            height: height,
            color: Colors.black.withOpacity(0.35),
          ),

          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                const Spacer(),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade300,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text("Author : ${book.author}"),
                        const SizedBox(height: 4),
                        Text(book.category),

                        const SizedBox(height: 12),

                        const Text(
                          "Synopsis:",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(book.description), 

                        const SizedBox(height: 16),

                        const Text("Rating"),
                        Row(
                          children: List.generate(
                            4,
                            (_) => const Icon(
                              Icons.star,
                              color: Colors.yellow,
                            ),
                          ),
                        ),
                        const Text("4.05"),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                                onPressed: () {},
                                child: const Text("READ NOW"),
                              ),
                            ),
                            const SizedBox(width: 12),
                            IconButton(
                              icon: const Icon(Icons.bookmark_border),
                              onPressed: () => _showSaveDialog(context),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: openWhatsApp,
                                icon: const Icon(Icons.chat),
                                label: const Text("WhatsApp"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: openEmail,
                                icon: const Icon(Icons.email),
                                label: const Text("Email"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.redAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
