import 'package:flutter/material.dart';
import '../models/item_laporan.dart';

class FormLaporPage extends StatefulWidget {
  final String namaPelapor;
  const FormLaporPage({super.key, required this.namaPelapor});

  @override
  State<FormLaporPage> createState() => _FormLaporPageState();
}

class _FormLaporPageState extends State<FormLaporPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _kontakController = TextEditingController();
  String _status = 'Ditemukan';

  void _simpanLaporan() {
    if (_formKey.currentState!.validate()) {
      final laporanBaru = ItemLaporan(
        namaBarang: _namaController.text,
        status: _status,
        lokasi: _lokasiController.text,
        deskripsi: _deskripsiController.text,
        kontak: _kontakController.text,
        pelapor: widget.namaPelapor,
      );
      Navigator.pop(context, laporanBaru);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Laporan Barang')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<String>(
              initialValue: _status,
              decoration: const InputDecoration(
                labelText: 'Jenis Laporan',
                border: OutlineInputBorder(),
              ),
              items: ['Ditemukan', 'Dicari']
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => _status = val!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Barang (misal: Dompet, Kunci)',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _lokasiController,
              decoration: const InputDecoration(
                labelText: 'Lokasi di Kampus',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _deskripsiController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Ciri-ciri / Keterangan Detail',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _kontakController,
              decoration: const InputDecoration(
                labelText: 'No. WhatsApp / Kontak Pelapor',
                border: OutlineInputBorder(),
              ),
              validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _simpanLaporan,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              child: const Text('Kirim Laporan', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}