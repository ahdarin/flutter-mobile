import 'package:flutter/material.dart';
import 'detail_product_page.dart';

class MainPage extends StatefulWidget {
  final String username;
  final String password;

  const MainPage({
    super.key,
    required this.username,
    required this.password,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}


class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final TextEditingController _inputController = TextEditingController();
  String _fromType = 'Celsius';
  String _toType = 'Fahrenheit';
  String _result = '';

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  double _convert(double value, String from, String to) {
    if (from == to) return value;

    double celsius;

    // Ubah nilai ke Celsius dulu
    switch (from) {
      case 'Celsius':
        celsius = value;
        break;
      case 'Fahrenheit':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'Kelvin':
        celsius = value - 273.15;
        break;
      case 'Reamur':
        celsius = value * 5 / 4;
        break;
      default:
        celsius = value;
    }

    // Dari Celsius ke satuan tujuan
    switch (to) {
      case 'Celsius':
        return celsius;
      case 'Fahrenheit':
        return (celsius * 9 / 5) + 32;
      case 'Kelvin':
        return celsius + 273.15;
      case 'Reamur':
        return celsius * 4 / 5;
      default:
        return value;
    }
  }

  // Home dan Fitur Tambahan (Konversi Suhu)
  Widget _buildHome() => Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Selamat Belajar, ${widget.username}!',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text('Nama Pengguna: ${widget.username}',
              style: const TextStyle(fontSize: 14, color: Colors.grey)),
          Text('Kata Sandi: ${widget.password}',
              style: const TextStyle(fontSize: 14, color: Colors.grey)),
          const Divider(height: 32),
          Text(
            'Konversi Suhu',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          // Dropdown untuk memilih jenis suhu awal dan tujuan
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _fromType,
                  decoration: const InputDecoration(
                    labelText: 'Dari',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Celsius', 'Fahrenheit', 'Kelvin', 'Reamur']
                      .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) => setState(() => _fromType = value!),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _toType,
                  decoration: const InputDecoration(
                    labelText: 'Ke',
                    border: OutlineInputBorder(),
                  ),
                  items: ['Celsius', 'Fahrenheit', 'Kelvin', 'Reamur']
                      .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) => setState(() => _toType = value!),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Input nilai suhu
          TextField(
            controller: _inputController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Masukkan nilai suhu',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 12),

          // Tombol konversi
          ElevatedButton(
            onPressed: () {
              final input = double.tryParse(_inputController.text);
              if (input != null) {
                final res = _convert(input, _fromType, _toType);
                setState(() =>
                    _result = '$_fromType → $_toType = ${res.toStringAsFixed(2)}');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[700],
              foregroundColor: Colors.white,
            ),
            child: const Text('Konversi'),
          ),

          const SizedBox(height: 12),

          // Hasil konversi
          Text(_result, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );


    // Produk (Daftar Materi Fisika)
  Widget _buildProduct() {
    final products = [
      {
        'name': 'Suhu',
        'image': 'assets/images/suhu.jpg',
        'desc': 'Suhu menunjukkan tingkat panas atau dinginnya suatu benda. '
            'Konversi satuannya dapat dilakukan antara Celsius, Fahrenheit, Kelvin, dan Reamur.',
        'diagram': 'assets/images/konversi-suhu.webp',
        'source': 'https://pemrogramanmatlab.com/2023/10/29/konversi-satuan-suhu-menggunakan-app-designer-matlab/'
      },
      {
        'name': 'Massa',
        'image': 'assets/images/massa.webp',
        'desc': 'Massa adalah ukuran banyaknya materi dalam suatu benda. '
            'Satuan umum yang digunakan antara lain gram, kilogram, dan ton.',
        'diagram': 'assets/images/konversi-massa.webp',
        'source': 'https://www.orami.co.id/magazine/satuan-massa'
      },
      {
        'name': 'Panjang',
        'image': 'assets/images/panjang.jpg',
        'desc': 'Panjang menunjukkan jarak antara dua titik. '
            'Contoh konversinya adalah 1 km = 1000 m, 1 m = 100 cm.',
        'diagram': 'assets/images/konversi-panjang.webp',
        'source': 'https://www.orami.co.id/magazine/konversi-panjang'
      },
      {
        'name': 'Waktu',
        'image': 'assets/images/waktu.jpeg',
        'desc': 'Waktu menunjukkan durasi berlangsungnya suatu peristiwa. '
            '1 jam = 60 menit = 3600 detik.',
        'diagram': 'assets/images/konversi-waktu.png',
        'source': 'https://pgmi.ipmafa.ac.id/2023/01/mengenal-waktu-jarak-dan-kecepatan.html'
      },
      {
        'name': 'Energi',
        'image': 'assets/images/energi.jpg',
        'desc': 'Energi adalah kemampuan untuk melakukan usaha atau kerja. '
            'Konversi energi: 1 kalori = 4,184 joule.',
        'diagram': 'assets/images/konversi-energi.webp',
        'source': 'https://www.instagram.com/p/C3ZPSCxhVm8/'
      },
    ];

    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                p['image'].toString(),
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              p['name'].toString(),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailProductPage(product: p),
                ),
              );
            },
          ),
        );
      },
    );
  }


  // Profil
  Widget _buildProfile() => Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/foto.jpg'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Ahda Rindang Al-Amin',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // Card biodata
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              shadowColor: Colors.green.withOpacity(0.3),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 12.0),
                child: Column(
                  children: [
                    const _ProfileItem(
                      icon: Icons.badge,
                      label: 'NIM',
                      value: '2311531003',
                    ),
                    const Divider(),
                    const _ProfileItem(
                      icon: Icons.school,
                      label: 'Program Studi',
                      value: 'Informatika, Universitas Andalas',
                    ),
                    const Divider(),
                    const _ProfileItem(
                      icon: Icons.phone,
                      label: 'No HP',
                      value: '+62 812-7547-1093',
                    ),
                    const Divider(),
                    const _ProfileItem(
                      icon: Icons.location_on,
                      label: 'Alamat',
                      value: 'Padang, Sumatera Barat',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

  @override
  Widget build(BuildContext context) {
    final pages = [_buildHome(), _buildProduct(), _buildProfile()];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Belajar Fisika'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green[800],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Materi'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// Menampilkan profil
class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.green[700], size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}