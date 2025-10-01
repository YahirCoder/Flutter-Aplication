import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> imagenes = [
      "https://picsum.photos/id/1015/600/300",
      "https://picsum.photos/id/1016/600/300",
      "https://picsum.photos/id/1018/600/300",
      "https://picsum.photos/id/1020/600/300",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Game Quiz")),
      drawer: const SideMenu(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // 🔹 Carrusel estilo Instagram
            CarouselSlider(
              options: CarouselOptions(
                height: 200,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                viewportFraction: 0.9,
              ),
              items: imagenes.map((url) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    url,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            // 🔹 Botones principales
            ElevatedButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text("Jugar"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizScreen()),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.leaderboard),
              label: const Text("Ranking"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              onPressed: () {},
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.settings),
              label: const Text("Configuración"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
              ),
              onPressed: () {},
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepPurple),
            child: Center(
              child: Text(
                "Menú Game Quiz",
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
          ),
          ExpansionTile(
            leading: const Icon(Icons.category, color: Colors.deepPurple),
            title: const Text("Categorías"),
            children: const [
              ListTile(title: Text("General")),
              ListTile(title: Text("Videojuegos")),
              ListTile(title: Text("Películas")),
            ],
          ),
          ExpansionTile(
            leading: const Icon(Icons.info, color: Colors.deepPurple),
            title: const Text("Ayuda"),
            children: const [
              ListTile(title: Text("Cómo jugar")),
              ListTile(title: Text("Sobre nosotros")),
            ],
          ),
        ],
      ),
    );
  }
}
