
import 'package:flutter/material.dart';

class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.travel_explore,
                  size: 90,
                  color: Colors.teal,
                ),
                const SizedBox(height: 24),
                Text(
                  'Wisata Sumut',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Wisata Sumut merupakan aplikasi katalog wisata '
                  'yang menyediakan informasi mengenai berbagai '
                  'destinasi menarik di Sumatera Utara.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.school),
                          title: Text('Universitas Negeri Medan'),
                          subtitle: Text('Program Studi Ilmu Komputer'),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.code),
                          title: Text('Pemrograman Mobile'),
                          subtitle: Text('Tugas Rutin Pertemuan 6'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
