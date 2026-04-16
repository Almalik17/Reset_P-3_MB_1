import 'package:flutter/material.dart';

class Pertemuan3 extends StatefulWidget {
  const Pertemuan3({super.key});

  @override
  State<Pertemuan3> createState() => _Pertemuan3State();
}

class _Pertemuan3State extends State<Pertemuan3> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TUGAS 3: Ubah warna AppBar
        title: const Text('Aplikasi Counter Pasha'),
        backgroundColor: Colors.teal[700],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Nilai Counter Saat Ini:',
              style: TextStyle(fontSize: 18, color: Colors.blueGrey),
            ),
            Text(
              '$_counter',
              // TUGAS 3: Ubah gaya teks angka
              style: const TextStyle(fontSize: 72, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _incrementCounter,
                  child: const Icon(Icons.add),
                ),
                const SizedBox(width: 10),

                // TUGAS 1: Tombol Reset di tengah
                ElevatedButton(
                  // TUGAS 2: Nonaktifkan jika counter 0
                  onPressed: _counter == 0 ? null : _resetCounter,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[100]),
                  child: const Text('RESET'),
                ),

                const SizedBox(width: 10),
                ElevatedButton(
                  // TUGAS 2: Nonaktifkan tombol minus jika 0
                  onPressed: _counter == 0 ? null : _decrementCounter,
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}