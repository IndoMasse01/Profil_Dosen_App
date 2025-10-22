// File: main.dart

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // Import package image_picker
import 'dart:io'; // Import untuk tipe File
import 'dosen.dart'; // Import data dosen
import 'detail_dosen_page.dart'; // Import halaman detail

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const DaftarDosenPage(), // Menggunakan halaman awal yang bersih
      debugShowCheckedModeBanner: false,
    );
  }
}

// Fungsi pembantu global untuk mendapatkan ImageProvider (dipakai di Daftar dan Detail)
ImageProvider _getImageProvider(dynamic path) {
  if (path is String) {
    return AssetImage(path);
  } else if (path is File) {
    return FileImage(path);
  }
  return const AssetImage('assets/images/default_dosen_photo.jpg'); // Fallback
}


// =======================================================
// Halaman 1: Daftar Dosen (Default View - Stateless Widget)
// =======================================================
class DaftarDosenPage extends StatelessWidget {
  const DaftarDosenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Daftar Profil Dosen",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        // Tombol Kelola Data di AppBar
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DaftarDosenAksiPage(),
                  ),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text(
                "Kelola Data",
                style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 10, bottom: 10),
        itemCount: daftarDosen.length,
        itemBuilder: (context, index) {
          final dosen = daftarDosen[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Material(
              color: Colors.white,
              elevation: 4,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailDosenPage(dosen: dosen),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: <Widget>[
                      // Foto Dosen (DAPAT BERUPA ASSET ATAU FILE)
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.indigo.shade100,
                        backgroundImage: _getImageProvider(dosen.fotoAssetPath), // Menggunakan fungsi pembantu
                      ),
                      const SizedBox(width: 15),
                      // Detail Nama dan Prodi
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dosen.nama,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              dosen.prodi,
                              style:
                                  TextStyle(fontSize: 14, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios,
                          size: 16, color: Colors.indigo), // Ikon panah
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


// ===============================================================
// Halaman 2: Daftar Dosen Aksi (Kelola Data - Stateful Widget)
// ===============================================================
class DaftarDosenAksiPage extends StatefulWidget {
  const DaftarDosenAksiPage({super.key});

  @override
  State<DaftarDosenAksiPage> createState() => _DaftarDosenAksiPageState();
}

class _DaftarDosenAksiPageState extends State<DaftarDosenAksiPage> {
  
  // State sementara untuk foto yang dipilih saat mengedit
  dynamic _selectedImage; 

  // Fungsi untuk memilih gambar dari galeri/kamera
  Future<void> _pilihGambar() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      // Tidak perlu setState di sini, karena setState akan dilakukan di StatefulBuilder
      _selectedImage = File(image.path); // Simpan sebagai File
    }
  }

  // Fungsi untuk menampilkan dialog konfirmasi penghapusan
  Future<void> _konfirmasiHapus(int index) async {
    final dosen = daftarDosen[index];
    final bool? shouldDelete = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: Text('Anda yakin ingin menghapus data dosen ${dosen.nama}?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false), // Batal
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true), // Hapus
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (shouldDelete == true) {
      _hapusDosen(index);
    }
  }

  // Fungsi yang benar-benar menghapus item
  void _hapusDosen(int index) {
    setState(() {
      final namaDosen = daftarDosen[index].nama;
      daftarDosen.removeAt(index);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$namaDosen berhasil dihapus.'),
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }

  // FUNGSI EDIT: NIP tidak bisa diubah (readOnly: true)
  Future<void> _showEditDialog(Dosen dosen, int index) async {
    // Reset state _selectedImage ke foto dosen saat ini
    _selectedImage = daftarDosen[index].fotoAssetPath; 
    
    TextEditingController nipController = TextEditingController(text: dosen.nip);
    TextEditingController namaController = TextEditingController(text: dosen.nama);
    TextEditingController prodiController = TextEditingController(text: dosen.prodi);
    TextEditingController emailController = TextEditingController(text: dosen.email);
    TextEditingController keahlianController = TextEditingController(text: dosen.keahlian);

    await showDialog(
      context: context,
      builder: (context) {
        // StatefulBuilder digunakan agar dialog bisa diupdate saat foto dipilih
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Edit Data Dosen'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Area Penggantian Foto
                    Center(
                      child: GestureDetector(
                        onTap: () async {
                          await _pilihGambar();
                          setDialogState(() {}); // Update tampilan dialog
                        },
                        child: CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.indigo.shade100,
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 40,
                                // Tampilkan foto yang dipilih atau foto lama
                                backgroundImage: _getImageProvider(_selectedImage),
                              ),
                              const Positioned(
                                bottom: 0,
                                right: 0,
                                child: Icon(Icons.camera_alt, color: Colors.indigo, size: 20),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // BIDANG NIP (READ-ONLY)
                    TextField(
                      controller: nipController,
                      decoration: const InputDecoration(labelText: 'NIP'),
                      readOnly: true, // NIP tidak bisa diubah
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
                    ),
                    TextField(
                      controller: namaController,
                      decoration: const InputDecoration(labelText: 'Nama'),
                    ),
                    TextField(
                      controller: prodiController,
                      decoration: const InputDecoration(labelText: 'Program Studi'),
                    ),
                    TextField(
                      controller: emailController,
                      decoration: const InputDecoration(labelText: 'Email'),
                    ),
                    TextField(
                      controller: keahlianController,
                      decoration: const InputDecoration(labelText: 'Keahlian'),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Batal'),
                ),
                TextButton(
                  onPressed: () {
                    // Update State List Dosen di halaman _DaftarDosenAksiPageState
                    setState(() {
                      // Membuat objek Dosen baru dengan semua perubahan
                      daftarDosen[index] = Dosen(
                        nama: namaController.text,
                        nip: nipController.text,
                        prodi: prodiController.text,
                        email: emailController.text,
                        keahlian: keahlianController.text,
                        fotoAssetPath: _selectedImage, // Menyimpan path/File foto yang baru
                      );
                    });
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${namaController.text} berhasil diperbarui.')),
                    );
                    Navigator.pop(context); // Tutup dialog
                  },
                  child: const Text('Simpan', style: TextStyle(color: Colors.indigo)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Kelola Data Dosen",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(top: 10, bottom: 10),
        itemCount: daftarDosen.length,
        itemBuilder: (context, index) {
          final dosen = daftarDosen[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Material(
              color: Colors.white,
              elevation: 4,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailDosenPage(dosen: dosen),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: <Widget>[
                      // Foto Dosen (DAPAT BERUPA ASSET ATAU FILE)
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.indigo.shade100,
                        backgroundImage: _getImageProvider(dosen.fotoAssetPath), // Menggunakan fungsi pembantu
                      ),
                      const SizedBox(width: 15),
                      // Detail Nama dan Prodi
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dosen.nama,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              dosen.prodi,
                              style:
                                  TextStyle(fontSize: 14, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                      // Tombol Aksi Edit (Fungsional)
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20, color: Colors.blue),
                        onPressed: () => _showEditDialog(dosen, index), // Panggil dialog edit
                      ),
                      // Tombol Aksi Hapus (Fungsional dengan Konfirmasi)
                      IconButton(
                        icon: const Icon(Icons.delete, size: 20, color: Colors.red),
                        onPressed: () => _konfirmasiHapus(index), 
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}