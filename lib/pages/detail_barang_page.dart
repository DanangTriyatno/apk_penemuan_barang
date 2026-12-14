import 'package:flutter/material.dart';
import '../models/item_laporan.dart';

class DetailBarangPage extends StatelessWidget {
  final ItemLaporan item;
  const DetailBarangPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Laporan Barang')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: item.status == 'Ditemukan'
                    ? Colors.green.shade100
                    : Colors.orange.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Status: ${item.status}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: item.status == 'Ditemukan'
                      ? Colors.green.shade900
                      : Colors.orange.shade900,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              item.namaBarang,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 32),
            _infoBaris('Lokasi Kampus', item.lokasi),
            _infoBaris('Deskripsi', item.deskripsi),
            _infoBaris('Pelapor', item.pelapor),
            _infoBaris('Kontak', item.kontak),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context, true);
                },
                style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Tandai Selesai / Barang Sudah Diambil'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoBaris(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 4),
          Text(nilai, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}