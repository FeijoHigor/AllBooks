import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:page_tests/core/models/book.dart';

class GoogleBooksService {
  final String baseUrl = 'https://www.googleapis.com/books/v1/volumes';

  Future<List<Book>> fetchBooks(String query,
      {int startIndex = 0}) async {
    final url = Uri.parse('$baseUrl?q=$query&startIndex=$startIndex');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List items = data['items'] ?? [];

      final books = items.map((item) => Book.fromJson(item)).toList();

      print('livros formatados: $books');

      return books;
    } else {
      throw Exception('Erro ao buscar livros: ${response.statusCode}');
    }
  }
}