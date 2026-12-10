import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/book.dart';
import 'add_book_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final Box box = Hive.box('books');

  Future<void> _openAddScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddBookScreen()),
    );
    setState(() {}); // تحديث القائمة بعد الرجوع
  }

  void _deleteBook(int index) {
    box.deleteAt(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final List<Book> books = box.values
        .map((e) => Book.fromMap(Map<dynamic, dynamic>.from(e as Map)))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Library',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_rounded,
                color: Colors.deepPurpleAccent),
            onPressed: _openAddScreen,
          ),
        ],
      ),
      body: books.isEmpty
          ? const Center(child: Text('No books yet. Tap + to add one.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];

                return Card(
                  color: const Color(0xFF21223A),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: const Icon(
                      Icons.book,
                      size: 40,
                      color: Colors.deepPurpleAccent,
                    ),
                    title: Text(book.title),
                    subtitle: Text(
                      '${book.author}\n'
                      '\$${book.price.toStringAsFixed(2)}  •  '
                      '${book.isAvailable ? "Available" : "Out of Stock"}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteBook(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurpleAccent,
        onPressed: _openAddScreen,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}