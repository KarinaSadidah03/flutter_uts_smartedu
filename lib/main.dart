import 'package:app_berita_microservice/screen/login.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartEdu', // judul aplikasi
      theme: ThemeData(
        // Tema warna utama
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange, // warna aksen utama
          primary: Colors.deepOrange, // tombol, appbar, highlight
          secondary: Colors.blue[900], // warna sekunder
        ),
        brightness: Brightness.light, // terang agar nyaman di mata
        useMaterial3: true, // tampilan modern minimalis
      ),
      home: const LoginPage(),
    );
  }
}
