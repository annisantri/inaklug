import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/home_page.dart';
import 'pages/tentang_kami.dart';
import 'pages/layanan_page.dart';
import 'pages/artikel_page.dart';
import 'pages/hubungi_kami.dart';

void main() {
  runApp(const InaklugApp());
}

class InaklugApp extends StatelessWidget {
  const InaklugApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Inaklug',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const HomePage(),
      routes: {
        '/home': (context) => const HomePage(),
        '/tentang': (context) => const TentangKamiPage(),
        '/layanan': (context) => const LayananPage(),
        '/artikel': (context) => const ArtikelPage(),
        '/hubungi': (context) => const HubungiKamiPage(),
      },
    );
  }
}