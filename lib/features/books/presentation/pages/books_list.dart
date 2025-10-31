
import 'package:flutter/scheduler.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:page_tests/core/models/book.dart';
import 'package:page_tests/core/services/google_books_service.dart';

class BooksList extends StatefulWidget {
  const BooksList({super.key});

  @override
  State<BooksList> createState() => _BooksListState();
}

class _BooksListState extends State<BooksList> {
  final _booksService = GoogleBooksService();
  List<Book> _books = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }
  
  Future<void> _loadBooks() async {
    try {
      setState(() {
        _isLoading = true;
      });
      final books = await _booksService.fetchBooks('javascript');

      setState(() {
        _books = books;
        _isLoading = false;
      });
    } catch (e) {
      print('Erro $e');
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    timeDilation = 1.5;

    return Scaffold(
      appBar: AppBar(title: Text("Lista de livros"), actions: [
        IconButton(onPressed: () {
          _loadBooks();
        }, icon: Icon(Icons.refresh))
      ],),
      body: Center(
        child: _isLoading ?
          CircularProgressIndicator() :
          ListView.builder(
            itemCount: _books.length,
            itemBuilder: (context, index) {
                final book = _books[index];
                final id = book.id;
                final title = book.title;
                final author = book.author;
                final thumbnail = book.thumbnailUrl;

                return ListTile(
                  leading: Hero(tag: 'book-image-$id', child: thumbnail != null
                      ? Image.network(thumbnail, width: 50, fit: BoxFit.cover,)
                      : const Icon(Icons.book),
                  ),
                  title: Hero(
                    tag: 'book-title-$id',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(title, style: TextStyle(fontSize: 16, color: Colors.black)),
                    ),
                  ),
                  subtitle: Hero(
                      tag: 'book-author-$id',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(author!, style: TextStyle(fontSize: 16, color: Colors.black)),
                    ),
                  ),
                  onTap: () {
                    context.push('/book-details/$id', extra: book);
                  },
                );
            },
          )
      )
    );
  }
}