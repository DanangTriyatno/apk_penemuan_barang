class ItemLaporan {
  String namaBarang;
  String status; // 'Ditemukan' atau 'Dicari'
  String lokasi;
  String deskripsi;
  String kontak;
  String pelapor;

  ItemLaporan({
    required this.namaBarang,
    required this.status,
    required this.lokasi,
    required this.deskripsi,
    required this.kontak,
    required this.pelapor,
  });
}