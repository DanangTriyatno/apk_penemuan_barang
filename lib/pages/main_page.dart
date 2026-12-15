import 'package:flutter/material.dart';
import '../models/item_laporan.dart';
import 'form_lapor_page.dart';
import 'detail_barang_page.dart';
import 'login_page.dart';

class MainPage extends StatefulWidget {
  final String namaUser;
  final String nimUser;

  const MainPage({super.key, required this.namaUser, required this.nimUser});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<ItemLaporan> _daftarBarang = [
    ItemLaporan(
      namaBarang: 'Tumbler Hitam',
      status: 'Ditemukan',
      lokasi: 'Gedung F Ruang 302',
      deskripsi: 'Tertinggal di meja barisan depan.',
      kontak: '081234567890',
      pelapor: 'Danang',
    ),
    ItemLaporan(
      namaBarang: 'KTM Mahasiswa',
      status: 'Ditemukan',
      lokasi: 'Kantin Pusat',
      deskripsi: 'Ditemukan di dekat kasir.',
      kontak: '089876543210',
      pelapor: 'Andi',
    ),
  ];

  void _bukaFormTambah() async {
    final hasil = await Navigator.push<ItemLaporan>(
      context,
      MaterialPageRoute(
        builder: (context) => FormLaporPage(namaPelapor: widget.namaUser),
      ),
    );

    if (hasil != null) {
      setState(() {
        _daftarBarang.insert(0, hasil);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> halaman = [
      _daftarBarang.isEmpty
          ? const Center(child: Text('Belum ada laporan barang.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _daftarBarang.length,
              itemBuilder: (context, index) {
                final item = _daftarBarang[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Icon(Icons.inventory_2, color: Colors.white),
                    ),
                    title: Text(
                      item.namaBarang,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${item.status} • ${item.lokasi}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      final hapus = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailBarangPage(item: item),
                        ),
                      );
                      if (hapus == true) {
                        setState(() {
                          _daftarBarang.removeAt(index);
                        });
                      }
                    },
                  ),
                );
              },
            ),
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.indigo,
              child: Icon(Icons.person, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(widget.namaUser, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('NIM: ${widget.nimUser}', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text('Keluar Akun', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 0 ? 'Daftar Lost & Found' : 'Profil Pengguna'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: halaman[_currentIndex],
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
              onPressed: _bukaFormTambah,
              icon: const Icon(Icons.add),
              label: const Text('Lapor Barang'),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Barang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}