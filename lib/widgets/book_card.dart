import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'book_tag.dart';

class BookCard extends StatelessWidget {
  final String title;
  final String author;
  final double price;
  final bool isAvailable;
  final Color coverColor;
  final VoidCallback onDelete;

  const BookCard({
    super.key,
    required this.title,
    required this.author,
    required this.price,
    required this.isAvailable,
    required this.coverColor,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: coverColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.book, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                Text(author, style: const TextStyle(color: AppColors.grey)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    BookTag(
                      text: '\$${price.toStringAsFixed(2)}',
                      color: Colors.white,
                    ),
                    BookTag(
                      text: isAvailable ? 'Available' : 'Out of Stock',
                      color: isAvailable ? AppColors.green : AppColors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete, color: AppColors.red),
          ),
        ],
      ),
    );
  }
}
