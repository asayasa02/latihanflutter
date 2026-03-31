import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BukuTamuApp());
}

class BukuTamuApp extends StatelessWidget {
  const BukuTamuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buku Tamu Alumni',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}