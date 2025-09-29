import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Kalkulator'),
        ),
        body: const CalculatorForm(),
      ),
    );
  }
}

class CalculatorForm extends StatefulWidget {
  const CalculatorForm({super.key});

  @override
  State<CalculatorForm> createState() => _CalculatorFormState();
}

class _CalculatorFormState extends State<CalculatorForm> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();

  String _hasil = '0';

  void _hitung(String operasi) {
    final double? angka1 = double.tryParse(_controller1.text);
    final double? angka2 = double.tryParse(_controller2.text);

    if (angka1 == null || angka2 == null) {
      setState(() {
        _hasil = 'Input tidak valid!';
      });
      return;
    }

    double? hasilPerhitungan;
    switch (operasi) {
      case 'kali':
        hasilPerhitungan = angka1 * angka2;
        break;
      case 'bagi':
        if (angka2 == 0) {
          hasilPerhitungan = double.infinity;
        } else {
          hasilPerhitungan = angka1 / angka2;
        }
        break;
      case 'tambah':
        hasilPerhitungan = angka1 + angka2;
        break;
      case 'kurang':
        hasilPerhitungan = angka1 - angka2;
        break;
    }

    setState(() {
      if (hasilPerhitungan != null) {
        if (hasilPerhitungan.isInfinite) {
          _hasil = 'Tidak terhingga';
        } else {
          _hasil = hasilPerhitungan.toString();
        }
      }
    });
  }
  
  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller1,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Angka Pertama',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),

          TextField(
            controller: _controller2,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Angka Kedua',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(onPressed: () => _hitung('tambah'), child: const Text('+')),
              ElevatedButton(onPressed: () => _hitung('kurang'), child: const Text('-')),
              ElevatedButton(onPressed: () => _hitung('kali'), child: const Text('x')),
              ElevatedButton(onPressed: () => _hitung('bagi'), child: const Text('/')),
            ],
          ),
          const SizedBox(height: 30),
          
          const Text(
            'Hasil:',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            _hasil,
            style: const TextStyle(fontSize: 24, color: Colors.blueAccent),
          ),
        ],
      ),
    );
  }
}