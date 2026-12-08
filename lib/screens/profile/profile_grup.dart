import 'package:flutter/material.dart';

/// Data satu pegawai.
class Pegawai {
  final String gambar;
  final String nama;
  final String npm;
  final String job;

  const Pegawai({
    required this.gambar,
    required this.nama,
    required this.npm,
    required this.job,
  });
}

class ProfileGrupScreen extends StatelessWidget {
  const ProfileGrupScreen({super.key});

  static const List<Pegawai> _daftarPegawai = [
    Pegawai(
      gambar: 'assets/images/members/pajri.jpeg',
      nama: 'Nama Pajri Muhamdad',
      npm: '0000000001',
      job: 'Bos Haji',
    ),
    Pegawai(
      gambar: 'assets/images/members/galuh.jpeg',
      nama: 'Nama Galuh Pauline',
      npm: '0000000002',
      job: 'Pemilik Saham',
    ),
    Pegawai(
      gambar: 'assets/images/members/nur.jpeg',
      nama: 'Nur Sulawesi',
      npm: '0000000003',
      job: 'Nu Gaduh',
    ),
    Pegawai(
      gambar: 'assets/images/members/aziz.jpeg',
      nama: 'Aziz Arbiansyah',
      npm: '5520124004',
      job: 'Office Boy',
    ),
  ];

  static const Color _red = Color(0xFFB71C1C);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pegawai',
          style: TextStyle(color: _red, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: _red),
        backgroundColor:
            isDark ? const Color(0xFF181A20) : const Color(0xFFEAF2FB),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [
                    Color(0xFF181A20),
                    Color(0xFF121318),
                    Color(0xFF1A1416),
                  ]
                : const [
                    Color(0xFFEAF2FB),
                    Color(0xFFF6F9FC),
                    Color(0xFFFFF5F5),
                  ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          itemCount: _daftarPegawai.length,
          itemBuilder: (context, index) {
            return _kartuPegawai(isDark, _daftarPegawai[index]);
          },
        ),
      ),
    );
  }

  Widget _kartuPegawai(bool isDark, Pegawai pegawai) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.25)
                : const Color(0xFF90A4AE).withValues(alpha: 0.14),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // GAMBAR
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              pegawai.gambar,
              width: 76,
              height: 76,
              fit: BoxFit.cover,
              // Tampil ikon jika file gambar belum ada
              errorBuilder: (_, __, ___) => Container(
                width: 76,
                height: 76,
                color: isDark
                    ? _red.withValues(alpha: 0.18)
                    : const Color(0xFFFFEBEE),
                child: const Icon(Icons.person, color: _red, size: 40),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // NAMA
                Text(
                  pegawai.nama,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                // NPM
                Text(
                  'NPM: ${pegawai.npm}',
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                // JOB
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    pegawai.job,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
