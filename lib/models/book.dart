class Book {
  final String title;
  final String author;
  final double price;
  final bool isAvailable;

  const Book({
    required this.title,
    required this.author,
    required this.price,
    required this.isAvailable,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'author': author,
      'price': price,
      'isAvailable': isAvailable,
    };
  }

  factory Book.fromMap(Map<dynamic, dynamic> map) {
    return Book(
      title: map['title'] as String,
      author: map['author'] as String,
      price: (map['price'] as num).toDouble(),
      isAvailable: map['isAvailable'] as bool,
    );
  }
}