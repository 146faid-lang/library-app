import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_colors.dart';
import '../widgets/book_field.dart';

class AddBookScreen extends StatefulWidget {
  const AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final titleController = TextEditingController();
  final authorController = TextEditingController();
  final priceController = TextEditingController();
  bool isAvailable = true;

  @override
  void dispose() {
    titleController.dispose();
    authorController.dispose();
    priceController.dispose();
    super.dispose();
  }

  void saveBook() {
    String title = titleController.text.trim();
    String author = authorController.text.trim();
    double? price = double.tryParse(priceController.text.trim());

    if (title.isEmpty || author.isEmpty || price == null || price < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields correctly')),
      );
      return;
    }

    Hive.box('books').add({
      'title': title,
      'author': author,
      'price': price,
      'isAvailable': isAvailable,
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Book')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    BookField(
                      controller: titleController,
                      hint: 'Book Title',
                      icon: Icons.title,
                    ),
                    const SizedBox(height: 14),
                    BookField(
                      controller: authorController,
                      hint: 'Author',
                      icon: Icons.person,
                    ),
                    const SizedBox(height: 14),
                    BookField(
                      controller: priceController,
                      hint: 'Price',
                      icon: Icons.attach_money,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 14),
                    SwitchListTile(
                      title: const Text('Is Available?'),
                      value: isAvailable,
                      activeTrackColor: AppColors.primary,
                      tileColor: AppColors.card,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: AppColors.border),
                      ),
                      onChanged: (value) {
                        setState(() {
                          isAvailable = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: saveBook,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.save),
                  label: const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
