import 'package:flutter/material.dart';
import 'dart:convert';

void main() {
  runApp(const TugasValidasiApp());
}

class TugasValidasiApp extends StatelessWidget {
  const TugasValidasiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TGS-723: Pemrograman Perangkat Bergerak',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenuScreen(),
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu Tugas TGS-723')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Soal1Screen())),
            child: const Text('Soal 1: Validasi Nama Produk'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Soal2Screen())),
            child: const Text('Soal 2: Pendaftaran Akun'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Soal3Screen())),
            child: const Text('Soal 3: Validasi Nomor Telepon'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Soal4Screen())),
            child: const Text('Soal 4: Validasi Tanggal Lahir'),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Soal5Screen())),
            child: const Text('Soal 5: Validasi Alamat Kompleks'),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// SOAL 1: Validasi Ganda & Regex Kustom
// ==========================================
class Soal1Screen extends StatefulWidget {
  const Soal1Screen({super.key});

  @override
  State<Soal1Screen> createState() => _Soal1ScreenState();
}

class _Soal1ScreenState extends State<Soal1Screen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soal 1: Nama Produk')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: 'Nama Produk', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Wajib diisi';
                  if (value.length < 5 || value.length > 30) return 'Panjang minimal 5 dan maksimal 30 karakter';
                  if (!RegExp(r'[0-9]').hasMatch(value)) return 'Harus mengandung setidaknya satu angka';
                  if (!RegExp(r'[A-Z]').hasMatch(value)) return 'Harus mengandung setidaknya satu huruf kapital';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    print('Nama Produk Valid: ${_namaController.text}');
                  }
                },
                child: const Text('Cek Nama'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SOAL 2: Validasi Formulir Pendaftaran
// ==========================================
class Soal2Screen extends StatefulWidget {
  const Soal2Screen({super.key});

  @override
  State<Soal2Screen> createState() => _Soal2ScreenState();
}

class _Soal2ScreenState extends State<Soal2Screen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  
  bool _isSuccess = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soal 2: Pendaftaran')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Email wajib diisi';
                  if (!RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+$").hasMatch(value)) {
                    return 'Format email tidak valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Kata Sandi', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Kata sandi wajib diisi';
                  // Minimal 8 char, 1 huruf kecil, 1 huruf besar, 1 angka
                  if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$').hasMatch(value)) {
                    return 'Min 8 karakter, 1 huruf besar, 1 huruf kecil, 1 angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _confirmController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Konfirmasi Kata Sandi', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Wajib diisi';
                  if (value != _passwordController.text) return 'Kata sandi tidak cocok';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isSuccess = _formKey.currentState!.validate();
                  });
                },
                child: const Text('Daftar'),
              ),
              const SizedBox(height: 10),
              if (_isSuccess)
                const Text(
                  'Pendaftaran Berhasil!',
                  style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                )
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SOAL 3: Validasi Nomor Telepon
// ==========================================
class Soal3Screen extends StatefulWidget {
  const Soal3Screen({super.key});

  @override
  State<Soal3Screen> createState() => _Soal3ScreenState();
}

class _Soal3ScreenState extends State<Soal3Screen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soal 3: Nomor Telepon')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Nomor Telepon', border: OutlineInputBorder()),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Wajib diisi';
                  if (!RegExp(r"^(\+62|\+1)\d+$").hasMatch(value)) {
                    return 'Format nomor tidak valid';
                  }
                  if (value.length < 10 || value.length > 15) {
                    return 'Panjang harus antara 10 hingga 15 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    print('Nomor Telepon Disimpan: ${_phoneController.text}');
                  }
                },
                child: const Text('Simpan'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SOAL 4: Validasi Tanggal Lahir (DD-MM-YYYY)
// ==========================================
class Soal4Screen extends StatefulWidget {
  const Soal4Screen({super.key});

  @override
  State<Soal4Screen> createState() => _Soal4ScreenState();
}

class _Soal4ScreenState extends State<Soal4Screen> {
  final _formKey = GlobalKey<FormState>();
  final _dobController = TextEditingController();
  String _parsedDateDisplay = '';

  @override
  void dispose() {
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soal 4: Tanggal Lahir')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _dobController,
                decoration: const InputDecoration(labelText: 'Tanggal Lahir (DD-MM-YYYY)', border: OutlineInputBorder(), hintText: 'Misal: 25-12-2000'),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Wajib diisi';
                  if (!RegExp(r"^\d{2}-\d{2}-\d{4}$").hasMatch(value)) return 'Format harus DD-MM-YYYY';

                  var parts = value.split('-');
                  int day = int.parse(parts[0]);
                  int month = int.parse(parts[1]);
                  int year = int.parse(parts[2]);

                  String isoFormat = '${parts[2]}-${parts[1]}-${parts[0]}';
                  DateTime? date = DateTime.tryParse(isoFormat);
                  
                  if (date == null) return 'Tanggal tidak valid';
                  
                  // Dart tryParse akan mengkoreksi 30-02-2023 menjadi 02-03-2023. 
                  // Kita cegah dengan pencocokan manual.
                  if (date.year != year || date.month != month || date.day != day) {
                    return 'Tanggal tidak valid';
                  }

                  if (date.isAfter(DateTime.now())) {
                    return 'Tanggal tidak boleh di masa depan';
                  }
                  
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    var parts = _dobController.text.split('-');
                    setState(() {
                      _parsedDateDisplay = '${parts[2]}-${parts[1]}-${parts[0]}';
                    });
                  } else {
                    setState(() {
                      _parsedDateDisplay = '';
                    });
                  }
                },
                child: const Text('Proses'),
              ),
              const SizedBox(height: 20),
              if (_parsedDateDisplay.isNotEmpty)
                Text(
                  'Tanggal Lahir yang valid:\n$_parsedDateDisplay',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                )
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// SOAL 5: Validasi Alamat (Global Validation)
// ==========================================
class Soal5Screen extends StatefulWidget {
  const Soal5Screen({super.key});

  @override
  State<Soal5Screen> createState() => _Soal5ScreenState();
}

class _Soal5ScreenState extends State<Soal5Screen> {
  final _formKey = GlobalKey<FormState>();
  final _jalanController = TextEditingController();
  final _posController = TextEditingController();
  final _kotaController = TextEditingController();
  
  String _globalError = '';

  @override
  void dispose() {
    _jalanController.dispose();
    _posController.dispose();
    _kotaController.dispose();
    super.dispose();
  }

  void _submitForm() {
    setState(() {
      _globalError = '';
    });

    if (_formKey.currentState!.validate()) {
      String gabungan = '${_jalanController.text} ${_posController.text} ${_kotaController.text}';
      
      if (gabungan.length > 200) {
        setState(() {
          _globalError = 'Alamat terlalu panjang, ringkas!';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Alamat terlalu panjang, ringkas!')),
        );
      } else {
        final addressData = {
          "jalan": _jalanController.text,
          "pos": _posController.text,
          "kota": _kotaController.text
        };
        print(jsonEncode(addressData));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Soal 5: Alamat')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              if (_globalError.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Text(
                    _globalError,
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              TextFormField(
                controller: _jalanController,
                decoration: const InputDecoration(labelText: 'Alamat Jalan', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Wajib diisi';
                  if (value.length < 10) return 'Minimal 10 karakter';
                  if (!RegExp(r'^(Jl\.|Jalan)').hasMatch(value)) {
                    return "Alamat harus diawali dengan 'Jl.' atau 'Jalan'";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _posController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Kode Pos', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Wajib diisi';
                  if (!RegExp(r"^\d{5}$").hasMatch(value)) return 'Kode Pos harus 5 digit angka';
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _kotaController,
                decoration: const InputDecoration(labelText: 'Kota', border: OutlineInputBorder()),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Wajib diisi';
                  if (value.length < 3) return 'Minimal 3 karakter';
                  if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(value)) {
                    return 'Kota hanya boleh huruf dan spasi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Kirim'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}