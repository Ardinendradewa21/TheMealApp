import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import 'detail_screen.dart'; // Kita akan buat file ini di langkah terakhir

class MealsScreen extends StatelessWidget {
  final String categoryName;

  const MealsScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final ApiService apiService = ApiService();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "$categoryName Meals",
        ), // Judul dinamis sesuai kategori (misal: "Seafood Meals")
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<MealSimple>>(
        future: apiService.getMealsByCategory(categoryName),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            final meals = snapshot.data!;

            // Tampilan Grid 2 Kolom (Kanan-Kiri)
            return GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Jumlah kolom
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8, // Mengatur rasio tinggi vs lebar kartu
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];

                return GestureDetector(
                  onTap: () {
                    // Navigasi ke Detail Screen membawa ID Makanan
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(mealId: meal.id),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Gambar Makanan (Expanded biar memenuhi ruang atas)
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.network(
                              meal.thumbnail,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, error, stack) =>
                                  const Icon(Icons.error),
                            ),
                          ),
                        ),
                        // Nama Makanan di bawah
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            meal.name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text("No Meals Found"));
        },
      ),
    );
  }
}
