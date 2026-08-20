import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pertemuan01/auth_gate.dart';
import 'firebase_options.dart';

void main() async {
  // Pastikan Flutter binding terinisialisasi
  WidgetsFlutterBinding.ensureInitialized();
  // Inisialisasi Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'LogiTrack App', // Tambahkan title untuk aplikasi
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug
      home: AuthGate(), // Menjadikan LoginPage sebagai halaman utama
    );
  }
}
