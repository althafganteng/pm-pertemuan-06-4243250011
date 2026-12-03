# Tugas Rutin 6 — Wisata Sumut

## Identitas Mahasiswa

| Keterangan | Data |
|---|---|
| Nama | Jatmiko Althaf Aziz |
| NIM | 4243250011 |
| Program Studi | Ilmu Komputer |
| Fakultas | Matematika dan Ilmu Pengetahuan Alam |
| Universitas | Universitas Negeri Medan |
| Mata Kuliah | Pemrograman Mobile |
| Tugas | Tugas Rutin Pertemuan 6 |


# Wisata Sumut

Aplikasi katalog wisata Sumatera Utara berbasis Flutter yang menampilkan informasi destinasi wisata, lokasi, deskripsi, dan harga tiket. Aplikasi menggunakan tampilan responsif dan navigasi multi-screen.


## Fitur Aplikasi

- Menampilkan katalog minimal 6 destinasi wisata Sumatera Utara.
- Grid katalog responsif berdasarkan ukuran layar.
- Halaman detail untuk setiap destinasi.
- Navigasi menggunakan NavigationBar dan NavigationRail.
- Halaman informasi tentang aplikasi.
- Tampilan responsif untuk perangkat ponsel dan layar lebar.

## Diagram Kelas

```mermaid
classDiagram
    class Destinasi {
        +int id
        +String nama
        +String kabupaten
        +String kategori
        +String deskripsi
        +String hargaTiket
        +IconData ikon
        +Color warna
    }

    class HalamanKatalog {
        +build(BuildContext)
    }

    class HalamanDetail {
        +Destinasi destinasi
        +build(BuildContext)
    }

    class HalamanTentang {
        +build(BuildContext)
    }

    class WisataApp {
        +build(BuildContext)
    }

    Destinasi <-- HalamanKatalog : menampilkan daftar
    Destinasi <-- HalamanDetail : menampilkan informasi
    WisataApp --> HalamanKatalog : navigasi
    WisataApp --> HalamanDetail : navigasi
    WisataApp --> HalamanTentang : navigasi
```

## Implementasi Desain Responsif

Aplikasi Wisata Sumut menerapkan desain responsif agar tampilannya dapat menyesuaikan ukuran layar perangkat. Pada halaman katalog, widget LayoutBuilder digunakan untuk membaca lebar area tampilan dan menentukan jumlah kolom grid. Layar dengan lebar kurang dari 600 dp menampilkan dua kolom, lebar 600 hingga kurang dari 900 dp menampilkan tiga kolom, sedangkan layar yang lebih lebar menampilkan empat kolom. Dengan cara ini, kartu destinasi tetap tertata dan mudah dibaca.

Pada halaman detail, ukuran layar juga diperiksa untuk menentukan susunan konten. Perangkat dengan lebar kurang dari 840 dp menggunakan susunan vertikal, sedangkan layar yang lebih lebar menggunakan susunan Row sehingga ilustrasi dan informasi wisata ditampilkan berdampingan. Navigasi menggunakan NavigationBar pada perangkat berukuran kecil dan NavigationRail pada layar lebar. Selain itu, konten halaman detail menggunakan SingleChildScrollView agar informasi tetap dapat diakses ketika tinggi layar terbatas. Pengaturan ukuran, susunan, dan scroll tersebut membantu mencegah overflow serta menjaga kenyamanan pengguna pada berbagai ukuran layar, mulai dari 360 hingga 1280 dp.

## Dokumentasi Screenshot Android

### 1. Halaman Katalog
![Halaman Katalog](screenshots/01-katalog.png)

### 2. Halaman Detail Wisata
![Halaman Detail](screenshots/02-detail.png)

### 3. Halaman Tentang
![Halaman Tentang](screenshots/03-tentang.png)


## Penggunaan AI

Dalam pengerjaan tugas ini, AI digunakan sebagai alat bantu untuk memahami konsep Flutter, membantu penyusunan kode, memperbaiki kesalahan, dan menyusun dokumentasi README. Seluruh kode dan hasil aplikasi diperiksa serta diuji kembali oleh mahasiswa.

