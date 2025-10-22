// Nama file: detail_dosen_page.dart

import 'package:flutter/material.dart';
import 'dart:io'; // Import untuk tipe File
import 'dosen.dart'; // Import model Dosen dari file dosen.dart

class DetailDosenPage extends StatelessWidget {
  final Dosen dosen;

  const DetailDosenPage({required this.dosen, super.key});

  @override
  Widget build(BuildContext context) {
    // Fungsi pembantu untuk menentukan ImageProvider
    ImageProvider _getImageProvider(dynamic path) {
      if (path is String) {
        return AssetImage(path);
      } else if (path is File) {
        return FileImage(path);
      }
      return const AssetImage('assets/images/default_dosen_photo.jpg'); // Fallback
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profil Lengkap",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white), // Warna ikon kembali
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Bagian Foto dan Nama
            Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.indigo.shade300,
                    width: 4,
                  ),
                ),
                child: CircleAvatar(
                  radius: 70,
                  // Menggunakan fungsi pembantu
                  backgroundImage: _getImageProvider(dosen.fotoAssetPath), 
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              dosen.nama,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              dosen.prodi,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.indigo,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Divider(height: 40, thickness: 1.5, indent: 20, endIndent: 20),

            // Bagian Detail Informasi menggunakan widget card pembantu
            _DetailItemCard(
              icon: Icons.badge,
              title: "NIP",
              value: dosen.nip,
              color: Colors.indigo.shade100,
            ),
            _DetailItemCard(
              icon: Icons.mail,
              title: "Email",
              value: dosen.email,
              color: Colors.indigo.shade50,
            ),
            _DetailItemCard(
              icon: Icons.star,
              title: "Bidang Keahlian",
              value: dosen.keahlian,
              color: Colors.indigo.shade100,
            ),

            const SizedBox(height: 30),

            // Tombol Kembali
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali ke Daftar Dosen"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget Pembantu: Item Card Detail
class _DetailItemCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _DetailItemCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.indigo.shade200, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: Colors.indigo, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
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