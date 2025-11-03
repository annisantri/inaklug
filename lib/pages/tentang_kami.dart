import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TentangKamiPage extends StatelessWidget {
  const TentangKamiPage({super.key});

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
    return TextButton(
      onPressed: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
      child: Text(
        title,
        style: GoogleFonts.poppins(fontSize: 18, color: Colors.black87),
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
                color: Colors.white, // putih biar kontras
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
            Image.asset('images/tentang_kami.jpg', fit: BoxFit.cover),
            _section(
              'PROFIL',
              'Didirikan pada tahun 2018, Inaklug merupakan konsultan pendidikan internasional yang berpengalaman dan terpercaya.',
            ),
            _imageText(
              'images/visi.jpg',
              'Visi',
              'Membangun SDM Indonesia yang tangguh, mandiri, dan profesional.',
            ),
            _imageText(
              'images/misi.jpg',
              'Misi',
              'Meningkatkan daya saing tinggi anak muda Indonesia di dunia internasional.',
            ),
            const SizedBox(height: 15),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/layanan'),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.purple),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50)),
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: Text('Layanan Kami',
                  style: GoogleFonts.poppins(color: Colors.black)),
            ),
            const SizedBox(height: 20),
            _hubungiKami(),
            _footer(),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, String content) => Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: GoogleFonts.poppins(fontSize: 14),
          textAlign: TextAlign.justify,
        ),
      ],
    ),
  );

  Widget _imageText(String path, String title, String desc) => Column(
    children: [
      Image.asset(path),
      _section(title, desc),
    ],
  );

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

  Widget _footer() => Container(
    color: const Color(0xFF4F46E5),
    padding: const EdgeInsets.all(12),
    width: double.infinity,
    child: Text(
      'Copyright 2022 - Inaklug Indonesia Hak Cipta dilindungi Undang-undang',
      style: GoogleFonts.poppins(color: Colors.white, fontSize: 12),
      textAlign: TextAlign.center,
    ),
  );
}
