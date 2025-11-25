import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Library untuk buka link Youtube
import '../models/meal_model.dart';
import '../services/api_service.dart';

class DetailScreen extends StatelessWidget {
  final String mealId;

  const DetailScreen({super.key, required this.mealId});

  // Fungsi untuk membuka link Youtube
  Future<void> _launchYoutube(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ApiService apiService = ApiService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Meal Detail"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<MealDetail>(
        future: apiService.getMealDetail(mealId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            final meal = snapshot.data!;

            return SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 30), // Spasi bawah biar tombol tidak mentok
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Gambar Besar di Atas
                  Image.network(
                    meal.thumbnail,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 2. Nama Makanan
                        Text(
                          meal.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87
                          ),
                        ),
                        const SizedBox(height: 8),

                        // 3. Tag Area & Category
                        Row(
                          children: [
                            _buildTag(Icons.public, meal.area),
                            const SizedBox(width: 10),
                            _buildTag(Icons.category, meal.category),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // 4. Ingredients (Bahan-bahan)
                        const Text(
                          "Ingredients",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        // Menampilkan list bahan menggunakan spread operator (...)
                        ...meal.ingredients.map((ingredient) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              const Icon(Icons.fiber_manual_record, size: 10, color: Colors.orange),
                              const SizedBox(width: 8),
                              Expanded(child: Text(ingredient)),
                            ],
                          ),
                        )),

                        const SizedBox(height: 24),

                        // 5. Instructions (Cara Masak)
                        const Text(
                          "Instructions",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          meal.instructions,
                          textAlign: TextAlign.justify,
                          style: const TextStyle(height: 1.5, fontSize: 15),
                        ),

                        const SizedBox(height: 30),

                        // 6. Tombol Video Tutorial
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              if (meal.youtubeUrl.isNotEmpty) {
                                _launchYoutube(meal.youtubeUrl);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("No video available")),
                                );
                              }
                            },
                            icon: const Icon(Icons.play_circle_fill),
                            label: const Text("Watch Tutorial on YouTube"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red, // Warna merah khas Youtube
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text("Detail not found"));
        },
      ),
    );
  }

  // Widget kecil untuk membuat Tag (Area/Category)
  Widget _buildTag(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.orange),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}