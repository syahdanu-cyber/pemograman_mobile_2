import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Aplikasi ini merupakan mini proyek Flutter sederhana '
          'yang menampilkan kartu profil pengguna. '
          'Pengguna dapat mengubah data profil melalui form edit '
          'dan mengganti tema terang/gelap secara otomatis sesuai sistem perangkat.',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }
}
