import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/categories_screen.dart'; // Nanti error ini hilang setelah kita buat filenya
import 'services/auth_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsi Mobile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      // Kita gunakan FutureBuilder untuk mengecek status login sebelum menampilkan halaman
      home: FutureBuilder<bool>(
        future: AuthService().isLoggedIn(),
        builder: (context, snapshot) {
          // 1. Saat sedang mengecek (Loading)
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // 2. Jika pengecekan selesai
          if (snapshot.hasData && snapshot.data == true) {
            // Jika status isLoggedIn = true, langsung ke Home
            return const CategoriesScreen();
          } else {
            // Jika false, ke Login
            return const LoginScreen();
          }
        },
      ),
    );
  }
}
