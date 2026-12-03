import 'package:flutter/material.dart';

class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupaten,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
  });

  final int id;
  final String nama;
  final String kabupaten;
  final String kategori;
  final String deskripsi;
  final String hargaTiket;
  final IconData ikon;
  final Color warna;
}

const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    kabupaten: 'Kabupaten Toba',
    kategori: 'Wisata Alam',
    deskripsi:
        'Danau vulkanik terbesar di Indonesia yang memiliki pemandangan alam indah dan udara sejuk. Pengunjung dapat menikmati panorama dan mengunjungi Pulau Samosir.',
    hargaTiket: 'Gratis',
    ikon: Icons.water,
    warna: Color(0xFF1976D2),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    kabupaten: 'Kabupaten Langkat',
    kategori: 'Wisata Alam',
    deskripsi:
        'Destinasi wisata alam yang terkenal dengan hutan tropis, aliran sungai, dan habitat orangutan Sumatera. Cocok untuk menikmati alam dan petualangan.',
    hargaTiket: 'Sesuai aktivitas',
    ikon: Icons.forest,
    warna: Color(0xFF388E3C),
  ),
  Destinasi(
    id: 3,
    nama: 'Berastagi',
    kabupaten: 'Kabupaten Karo',
    kategori: 'Wisata Pegunungan',
    deskripsi:
        'Kawasan wisata dataran tinggi dengan udara sejuk, pemandangan pegunungan, pasar buah, dan berbagai destinasi alam yang menarik.',
    hargaTiket: 'Bervariasi',
    ikon: Icons.landscape,
    warna: Color(0xFF689F38),
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    kabupaten: 'Kota Medan',
    kategori: 'Wisata Sejarah',
    deskripsi:
        'Bangunan bersejarah peninggalan Kesultanan Deli yang memiliki arsitektur unik dengan perpaduan gaya Melayu, Islam, dan Eropa.',
    hargaTiket: 'Berbayar',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    kabupaten: 'Kabupaten Karo',
    kategori: 'Wisata Alam',
    deskripsi:
        'Air terjun tinggi yang berada di kawasan perbukitan dekat Danau Toba. Tempat ini menawarkan panorama alam dan pemandangan yang memukau.',
    hargaTiket: 'Berbayar',
    ikon: Icons.waterfall_chart,
    warna: Color(0xFF0097A7),
  ),
  Destinasi(
    id: 6,
    nama: 'Pantai Pandan',
    kabupaten: 'Kabupaten Tapanuli Tengah',
    kategori: 'Wisata Pantai',
    deskripsi:
        'Pantai dengan pasir yang indah dan suasana pesisir yang cocok untuk bersantai, menikmati pemandangan laut, dan berlibur bersama keluarga.',
    hargaTiket: 'Bervariasi',
    ikon: Icons.beach_access,
    warna: Color(0xFF0288D1),
  ),
];

Destinasi? cariDestinasi(int id) {
  for (final destinasi in daftarDestinasi) {
    if (destinasi.id == id) {
      return destinasi;
    }
  }

  return null;
}
