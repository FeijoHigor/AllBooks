import 'package:flutter/material.dart';
import 'package:page_tests/core/models/book.dart';

class BookDetails extends StatelessWidget {
  final Book book;

  const BookDetails({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
      ),
      body: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: Hero(tag: 'book-image-${book.id}', child: Image.network(book.thumbnailUrl!, width: 50, fit: BoxFit.cover,)),
          ),
          Row(
            children: [
              Hero(
                  tag: 'book-title-${book.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: Text(book.title, style: TextStyle(fontSize: 16, color: Colors.black)),
                  ),
              ),
              Hero(
                tag: 'book-author-${book.id}',
                child: Material(
                  color: Colors.transparent,
                  child: Text(book.author!, style: TextStyle(fontSize: 16, color: Colors.black)),
                ),
              ),
            ],
          )
        ],
      )
    );
  }
}