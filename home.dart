import 'package:flutter/material.dart';
import 'book_detail.dart';       // halaman detail
import 'book.dart';             // file yang berisi class Book & bookList

class Page2 extends StatelessWidget {
  final String username;
  const Page2({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Buku - Welcome $username"),
        backgroundColor: const Color.fromARGB(255, 191, 154, 198),
        automaticallyImplyLeading: false,
      ),
      floatingActionButton: ElevatedButton(
        onPressed: () {
          Navigator.pop(context); // logout kembali ke login
        },
        child: const Text("Log Out"),
      ),
      body: ListView.builder(
        itemCount: bookList.length,
        itemBuilder: (context, index) {
          final book = bookList[index];
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Image.asset(
                book.imageAsset,
                width: 50,
                height: 70,
                fit: BoxFit.cover,
              ),
              title: Text(
                book.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(book.author),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookDetailPage(book: book),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
