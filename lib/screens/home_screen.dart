import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_colors.dart';
import '../widgets/book_card.dart';
import 'add_book_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openAddScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddBookScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('books');

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu_book_outlined,
            color: AppColors.primary, size: 30),
        title: const Text('My Library'),
        actions: [
          IconButton(
            onPressed: () => openAddScreen(context),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.add),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box box, child) {
          if (box.isEmpty) {
            return const Center(
              child: Text('No books yet',
                  style: TextStyle(color: AppColors.grey)),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
            itemCount: box.length,
            itemBuilder: (context, index) {
              final book = box.getAt(index) as Map;

              return BookCard(
                title: book['title'],
                author: book['author'],
                price: book['price'],
                isAvailable: book['isAvailable'],
                coverColor: AppColors
                    .covers[(box.keyAt(index) as int) % AppColors.covers.length],
                onDelete: () => box.deleteAt(index),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => openAddScreen(context),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
