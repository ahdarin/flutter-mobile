import 'package:flutter/material.dart';

class HomeMain extends StatefulWidget {
  const HomeMain({super.key});

  @override
  State<HomeMain> createState() => _HomeMainState();
}

class _HomeMainState extends State<HomeMain> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final username = args?['username'] ?? 'Guest';
    final password = args?['password'] ?? '-';

    // Isi konten setiap tab
    final List<Widget> _pages = [
      Center(child: Text('Selamat datang, $username!', style: const TextStyle(fontSize: 18))),
      Center(child: Text('Password kamu: $password', style: const TextStyle(fontSize: 18))),
      const Center(child: Text('Halaman Setting', style: TextStyle(fontSize: 18))),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Utama')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.lock), label: 'Password'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
