import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Variabel state untuk menyimpan hitungan
  double counter = 0.0;
  // Notifier khusus untuk mengontrol animasi progress bar
  late ValueNotifier<double> _valueNotifier;

  @override
  void initState() {
    super.initState();
    // Inisialisasi nilai awal saat aplikasi pertama kali dijalankan
    _valueNotifier = ValueNotifier(0.0);
  }

  @override
  void dispose() {
    // Membersihkan notifier saat widget tidak lagi digunakan
    _valueNotifier.dispose();
    super.dispose();
  }

  // Method untuk menambah hitungan
  void incrementCounter() {
    setState(() {
      if (counter < 33) {
        counter++;
        // Ubah nilai notifier agar progress bar ikut berubah
        // Rumus: (hitungan saat ini / total hitungan) * 100
        _valueNotifier.value = (counter / 33) * 100;
      }
    });
  }

  // Method untuk mereset hitungan
  void resetCounter() {
    setState(() {
      counter = 0.0;
      _valueNotifier.value = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 248, 208, 16),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Teks hitungan di atas progress bar
                Text(
                  '${(counter.round())}',
                  style: const TextStyle(fontSize: 50),
                ),
                const SizedBox(height: 20),
                // Widget Circular Progress Bar
                SimpleCircularProgressBar(
                  progressColors: const [Colors.amberAccent],
                  size: 300,
                  progressStrokeWidth: 20,
                  backStrokeWidth: 10,
                  mergeMode: true,
                  maxValue: 100,
                  animationDuration: 0,
                  valueNotifier: _valueNotifier,
                  onGetText: (value) {
                    // Teks hitungan besar di tengah progress bar
                    return Text(
                      '${(counter.round())}',
                      style: const TextStyle(fontSize: 170),
                    );
                  },
                ),
                const SizedBox(height: 50),
                // Tombol utama untuk menambah hitungan
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(58)),
                  child: InkWell(
                    onTap: incrementCounter,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(color: Colors.white),
                      child: const Icon(
                        Icons.fingerprint,
                        size: 100,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Tombol reset di pojok kanan bawah
        floatingActionButton: FloatingActionButton(
          onPressed: resetCounter,
          child: const Icon(Icons.refresh_outlined),
        ),
      ),
    );
  }
}