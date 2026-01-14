class Book {
  final int? id;
  final String title;
  final String author;
  final String category;
  final String image;
  final String description;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.image,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'category': category,
      'image': image,
      'description': description,
    };
  }
}
