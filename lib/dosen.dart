// Nama file: dosen.dart

import 'dart:io'; // Import untuk tipe File

class Dosen {
  final String nip;
  String nama;
  String prodi;
  String email;
  String keahlian;
  
  // Mengubah tipe fotoAssetPath menjadi dynamic (bisa String atau File)
  dynamic fotoAssetPath; 

  Dosen({
    required this.nip,
    required this.nama,
    required this.prodi,
    required this.email,
    required this.keahlian,
    required this.fotoAssetPath,
  });
}

// Data Aset Gambar Unik
// Anda HARUS memastikan file-file ini ada di folder assets/images/
const String fotoDosen1 = 'assets/images/WhatsApp Image 2025-10-18 at 16.38.26_e861f2c8.jpg'; 
const String fotoDosen2 = 'assets/images/WhatsApp Image 2025-10-18 at 16.39.34_3bd6b8d1.jpg'; 
const String fotoDosen3 = 'assets/images/WhatsApp Image 2025-10-18 at 16.37.43_ee2b8214.jpg'; 

// Data Dosen yang dapat diubah
List<Dosen> daftarDosen = [
  Dosen(
    nama: "Dr. Dede Purnomo",
    nip: "198001012005011001",
    prodi: "Teknik Informatika",
    email: "dede.purnomo@uni.ac.id",
    keahlian: "Kecerdasan Buatan (AI) & Pembelajaran Mesin",
    // Menggunakan path yang berbeda untuk setiap dosen
    fotoAssetPath: fotoDosen1,
  ),
  Dosen(
    nama: "Prof. Dr. Winda Lestari",
    nip: "197505152000032002",
    prodi: "Sistem Informasi",
    email: "winda.lestari@uni.ac.id",
    keahlian: "Basis Data Lanjut & Keamanan Siber",
    // Menggunakan path yang berbeda
    fotoAssetPath: fotoDosen2,
  ),
  Dosen(
    nama: "Ir. Joko Susilo, M.T.",
    nip: "198511202010021003",
    prodi: "Teknik Elektro",
    email: "joko.susilo@uni.ac.id",
    keahlian: "Sistem Tertanam dan Robotika",
    // Menggunakan path yang berbeda
    fotoAssetPath: fotoDosen3,
  ),
];