class Book {
  final String id;
  final String title;
  final String? author;
  final String? description;
  final String? thumbnailUrl;
  final String? publishedDate;

  Book({
    required this.id,
    required this.title,
    this.author,
    this.description,
    this.thumbnailUrl,
    this.publishedDate,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] as Map<String, dynamic>? ?? {};
    final imageLinks = volumeInfo['imageLinks'] as Map<String, dynamic>? ?? {};

    return Book(
      id: json['id'] ?? '',
      title: volumeInfo['title'] ?? 'Sem título',
      author: (volumeInfo['authors'] != null && volumeInfo['authors'].isNotEmpty) ? (volumeInfo['authors'] as List).first : 'Autor desconhecido',
      description: volumeInfo['description'] ?? '',
      thumbnailUrl: imageLinks['thumbnail'],
      publishedDate: volumeInfo['publishedDate'],
    );
  }
}