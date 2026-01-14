class Favorite {
  final int? id;
  final int bookId;
  final String title;
  final String author;
  final String category;
  final String image;
  final String status;

  Favorite({
    this.id,
    required this.bookId,
    required this.title,
    required this.author,
    required this.category,
    required this.image,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bookId': bookId,
      'title': title,
      'author': author,
      'category': category,
      'image': image,
      'status': status,
    };
  }
}
