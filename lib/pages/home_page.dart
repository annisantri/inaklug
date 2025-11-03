import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showMenu(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black.withOpacity(0.2),
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, anim1, anim2) => const SizedBox.shrink(),
      transitionBuilder: (context, anim1, anim2, child) {
        final height = MediaQuery.of(context).size.height;

        return Stack(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(color: Colors.black.withOpacity(0.2)),
            ),
            Transform.translate(
              offset: Offset(0, (-1 + anim1.value) * height * 0.33),
              child: Align(
                alignment: Alignment.topCenter,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: double.infinity,
                    height: height * 0.33,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Padding(
                      padding:
                      const EdgeInsets.only(top: 40, left: 20, right: 10),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset('images/inaklug.png',
                                    width: 48, height: 48),
                                IconButton(
                                  icon: const Icon(Icons.close, size: 28),
                                  onPressed: () => Navigator.pop(context),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            _menuItem(context, 'HOME', '/home'),
                            _menuItem(context, 'TENTANG KAMI', '/tentang'),
                            _menuItem(context, 'LAYANAN KAMI', '/layanan'),
                            _menuItem(context, 'ARTIKEL', '/artikel'),
                            _menuItem(context, 'HUBUNGI KAMI', '/hubungi'),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _menuItem(BuildContext context, String title, String route) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15.0),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4F46E5), Color(0xFF9333EA)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        title: Row(
          children: [
            Image.asset('images/inaklug.png', height: 35),
            const SizedBox(width: 8),
            const Text(
              'Inaklug',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => _showMenu(context),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Image.asset('images/first_pict.jpg', fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('Tentang Kami\n'
                '\nINAKLUG adalah Konsultan Pendidikan Internasional di Indonesia yang sudah memberangkatkan lebih dari 3000 mahasiswa Indonesia yang ingin kuliah, perjalanan wisata dan berkarir di negara maju di dunia.',
                style: GoogleFonts.poppins(fontSize: 14),
                textAlign: TextAlign.justify,
              ),
            ),
            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Layanan Kami',
                     style: GoogleFonts.poppins(
                       fontSize: 20,
                       fontWeight: FontWeight.bold,
                       color: Colors.black),
                  ),
                  const SizedBox(height: 16),
                  _layananItem('images/studi_S1.png', 'Program Studi S1'),
                  _layananItem('images/studi_S2.jpg', 'Program Studi S2'),
                  _layananItem('images/perawat.jpg', 'Program Perawat'),
                  _layananItem('images/kursus.jpg', 'Program Kursus'),
                ],
              ),
            ),

            const SizedBox(height: 30),

            _konselingCard(),
            const SizedBox(height: 40),

            Text(
              'Artikel Terbaru',
                style: GoogleFonts.poppins(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _artikelItem('images/artikel1.jpg',
                'Belajar bahasa Jerman melalui Goethe Institute'),
            _artikelItem('images/artikel2.jpg',
                'Jerman targetkan pariwisata pada tahun 2022 meningkat pada kuartal 1'),
            const SizedBox(height: 30),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/artikel'),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.purple),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)),
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: Text('Artikel Lainnya',
                  style: GoogleFonts.poppins(color: Colors.black)),
            ),

            const SizedBox(height: 30),

            _hubungiKami(),

            //Footer
            _footer(),
          ],
        ),
      ),
    );
  }

  Widget _artikelItem(String path, String title) => Padding(
    padding: const EdgeInsets.all(12.0),
    child: Card(
      elevation: 3,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(path, fit: BoxFit.cover),
          ),
          Padding(
            padding:
            const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                  fontSize: 15, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    ),
  );

  Widget _layananItem(String path, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              path,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            height: 180,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  Colors.purple.withOpacity(0.5),
                  Colors.black.withOpacity(0.2),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            left: 16,
            child: Text(
              title,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                shadows: [
                  const Shadow(
                    color: Colors.black54,
                    offset: Offset(1, 1),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _konselingCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF9333EA), Color(0xFF4F46E5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'GRATIS\nKONSELING\nSTUDI DI LUAR NEGERI',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Konsultasi seputar\nKuliah/bekerja di luar negeri',
              style: GoogleFonts.poppins(
                color: Colors.white.withOpacity(0.9),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
              label: Text(
                'Mulai Konsultasi',
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _hubungiKami() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text('Hubungi Kami',
              style: GoogleFonts.poppins(
                  fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Text(
            'Kantor Pusat:\nMULA BY GALERIA JAKARTA, CILANDAK TOWN SQUARE, LT. BASEMENT.\n\nPhone: 085286754052',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          const SizedBox(height: 25),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4F46E5),
              padding:
              const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            child: Text('LOKASI KAMI',
                style: GoogleFonts.poppins(color: Colors.white)),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF9333EA)),
              padding:
              const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            child: Text('KIRIM PESAN',
                style: GoogleFonts.poppins(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  Widget _footer() {
    return Container(
      color: const Color(0xFF4F46E5),
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      child: Text(
        'Copyright 2022 - Inaklug Indonesia Hak Cipta dilindungi Undang-undang',
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
