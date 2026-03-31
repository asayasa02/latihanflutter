import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import google_fonts
import '../models/alumni.dart';
import 'package:intl/intl.dart'; // Untuk format tanggal (jalankan: flutter pub add intl)

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Alumni> _daftarTamu = [];
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _angkatanController = TextEditingController();
  final _pesanController = TextEditingController();

  void _tambahData() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _daftarTamu.insert(
          0,
          Alumni(
            // Tambah ke paling atas
            nama: _namaController.text,
            angkatan: _angkatanController.text,
            pesan: _pesanController.text,
            tanggal: DateTime.now(),
          ),
        );
      });
      _namaController.clear();
      _angkatanController.clear();
      _pesanController.clear();
      FocusScope.of(context).unfocus(); // Tutup keyboard

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data berhasil disimpan!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB), // Warna background soft
      body: CustomScrollView(
        slivers: [
          // APP BAR MODERN (SliverAppBar)
          SliverAppBar(
            expandedHeight: 120.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Buku Tamu Alumni',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                  ),
                ),
              ),
            ),
          ),

          // BAGIAN FORM INPUT
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Isi Kehadiran",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 15),
                        _buildTextField(
                          _namaController,
                          "Nama Lengkap",
                          Icons.person,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          _angkatanController,
                          "Angkatan",
                          Icons.school,
                          isNumber: true,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          _pesanController,
                          "Pesan & Kesan",
                          Icons.chat_bubble,
                          maxLines: 3,
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _tambahData,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2575FC),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Kirim Pesan",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // LABEL DAFTAR
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                "Alumni yang Hadir",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // LIST DAFTAR ALUMNI
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final tamu = _daftarTamu[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: const Color(
                        0xFF6A11CB,
                      ).withValues(alpha: 0.1),
                      child: Text(
                        tamu.nama[0].toUpperCase(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6A11CB),
                        ),
                      ),
                    ),
                    title: Text(
                      tamu.nama,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Angkatan ${tamu.angkatan}",
                          style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          tamu.pesan,
                          style: const TextStyle(color: Colors.black87),
                        ),
                      ],
                    ),
                    trailing: Text(
                      DateFormat('HH:mm').format(tamu.tanggal),
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ),
                ),
              );
            }, childCount: _daftarTamu.length),
          ),

          // Spacer bawah agar tidak mentok
          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }

  // Helper Widget untuk Textfield biar rapi
  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool isNumber = false,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF2575FC)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.black12),
        ),
      ),
      validator: (value) => value!.isEmpty ? '$label wajib diisi' : null,
    );
  }
}
