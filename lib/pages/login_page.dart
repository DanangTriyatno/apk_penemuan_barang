import 'package:flutter/material.dart';
import 'main_page.dart';

// Daftar akun yang boleh masuk. NIM menjadi kuncinya.
const Map<String, Map<String, String>> _daftarAkun = {
  '250215009': {'nama': 'Danang Tryatno', 'password': 'danang123'},
  '250215010': {'nama': 'Andi pratama', 'password': 'andi123'},
};

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _nimController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _sembunyikanPassword = true;

  @override
  void dispose() {
    _nimController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(pesan)),
    );
  }

  void _masuk() {
    final nim = _nimController.text.trim();
    final password = _passwordController.text;

    // 1. Cek apakah kolom sudah diisi
    if (nim.isEmpty || password.isEmpty) {
      _tampilkanPesan('Silakan masukkan NIM dan password terlebih dahulu.');
      return;
    }

    // 2. Cari akun berdasarkan NIM, lalu cocokkan password
    final akun = _daftarAkun[nim];
    if (akun == null || akun['password'] != password) {
      _tampilkanPesan('Login gagal. NIM atau password salah.');
      return;
    }

    // 3. Login berhasil
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => MainPage(namaUser: akun['nama']!, nimUser: nim),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.inventory_2_outlined, size: 64, color: Colors.indigo),
              const SizedBox(height: 16),
              const Text(
                'Lost & Found Kampus',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Silakan masuk untuk mengakses sistem pelaporan.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: _nimController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'NIM',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _passwordController,
                obscureText: _sembunyikanPassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _sembunyikanPassword ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _sembunyikanPassword = !_sembunyikanPassword;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _masuk,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Masuk ke Aplikasi', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}