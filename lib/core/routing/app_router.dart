import 'package:go_router/go_router.dart';
import 'package:page_tests/core/models/book.dart';
import 'package:page_tests/features/books/presentation/pages/book_details.dart';
import 'package:page_tests/features/books/presentation/pages/books_list.dart';

final GoRouter appRouter = GoRouter(
    routes: [
      GoRoute(
          path: '/',
          builder: (context, state) => const BooksList()
      ),
      GoRoute(
          path: '/book-details/:id',
          builder: (context, state) {
            final book = state.extra as Book;
            return BookDetails(book: book);
          }
      ),
    ]
);