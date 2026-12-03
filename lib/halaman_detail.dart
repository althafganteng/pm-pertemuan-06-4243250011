import 'package:flutter/material.dart';

import 'data.dart';

class HalamanDetail extends StatelessWidget {
  const HalamanDetail({
    super.key,
    required this.destinasi,
  });

  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    if (destinasi == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Detail Wisata'),
        ),
        body: const Center(
          child: Text('Destinasi wisata tidak ditemukan.'),
        ),
      );
    }

    final wisata = destinasi!;
    final lebar = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        title: Text(wisata.nama),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: lebar >= 840
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: IlustrasiWisata(wisata: wisata),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 3,
                    child: InformasiWisata(wisata: wisata),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IlustrasiWisata(wisata: wisata),
                  const SizedBox(height: 24),
                  InformasiWisata(wisata: wisata),
                ],
              ),
      ),
    );
  }
}

class IlustrasiWisata extends StatelessWidget {
  const IlustrasiWisata({
    super.key,
    required this.wisata,
  });

  final Destinasi wisata;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 280,
      decoration: BoxDecoration(
        color: wisata.warna.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              wisata.ikon,
              size: 120,
              color: wisata.warna,
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: wisata.warna,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                wisata.kategori,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InformasiWisata extends StatelessWidget {
  const InformasiWisata({
    super.key,
    required this.wisata,
  });

  final Destinasi wisata;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          wisata.nama,
          style: teks.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.location_on_outlined),
            const SizedBox(width: 8),
            Expanded(
              child: Text(wisata.kabupaten),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'Tentang Destinasi',
          style: teks.titleLarge,
        ),
        const SizedBox(height: 12),
        Text(
          wisata.deskripsi,
          style: teks.bodyLarge,
        ),
        const SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: Icon(
              Icons.confirmation_number_outlined,
              color: wisata.warna,
            ),
            title: const Text('Informasi Tiket'),
            subtitle: Text(wisata.hargaTiket),
          ),
        ),
      ],
    );
  }
}
