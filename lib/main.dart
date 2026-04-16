import 'package:flutter/material.dart';
import 'pertemuan3.dart'; // Import file baru kita

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Pertemuan3(), // Panggil class dari file pertemuan3.dart
    );
  }
}