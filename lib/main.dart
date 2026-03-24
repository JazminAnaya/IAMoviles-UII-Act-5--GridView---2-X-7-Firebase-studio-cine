import 'package:flutter/material.dart';

void main() {
  runApp(const CinepolisApp());
}

class CinepolisApp extends StatelessWidget {
  const CinepolisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, // Habilita Material 3 (estándar moderno)
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF003399),
          primary: const Color(0xFF003399), // Azul Rey
          surface: Colors.white,
        ),
      ),
      home: const CarteleraScreen(),
    );
  }
}

class CarteleraScreen extends StatelessWidget {
  const CarteleraScreen({super.key});

  // Lista explícita de las 14 películas para Cinépolis Valtierra
  final List<Map<String, dynamic>> peliculas = const [
    {'titulo': 'Avengers: Endgame', 'dir': 'Anthony Russo', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/avengers%20endgame.jfif', 'rate': 5},
    {'titulo': 'Inception', 'dir': 'Christopher Nolan', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/inception.jfif', 'rate': 4},
    {'titulo': 'The Batman', 'dir': 'Matt Reeves', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/batman.jfif', 'rate': 5},
    {'titulo': 'Spider-Man', 'dir': 'Jon Watts', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/spiderman.jfif', 'rate': 4},
    {'titulo': 'Interstellar', 'dir': 'Christopher Nolan', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/interestelar.jfif', 'rate': 5},
    {'titulo': 'Dune: Part Two', 'dir': 'Denis Villeneuve', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/dune.jfif', 'rate': 5},
    {'titulo': 'Joker', 'dir': 'Todd Phillips', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/joker.jfif', 'rate': 4},
    {'titulo': 'Avatar 2', 'dir': 'James Cameron', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/avatar.jfif', 'rate': 4},
    {'titulo': 'The Flash', 'dir': 'Andy Muschietti', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/flash.jpg', 'rate': 3},
    {'titulo': 'Super Mario', 'dir': 'Aaron Horvath', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/super%20mario.jfif', 'rate': 5},
    {'titulo': 'Oppenheimer', 'dir': 'Christopher Nolan', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/oppenhaimer.jfif', 'rate': 5},
    {'titulo': 'Barbie', 'dir': 'Greta Gerwig', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/barbie.jfif', 'rate': 4},
    {'titulo': 'John Wick 4', 'dir': 'Chad Stahelski', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/jonh%20wick.jfif', 'rate': 5},
    {'titulo': 'Top Gun: Mav', 'dir': 'Joseph Kosinski', 'img': 'https://raw.githubusercontent.com/JazminAnaya/Act5-Gridview-Cinepolis-Valtierra/refs/heads/main/top%20gun.jfif', 'rate': 5},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CINÉPOLIS VALTIERRA',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF003399), // Azul Rey
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        // Configuración de 2 columnas
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.65, // Relación de aspecto para evitar cortes
        ),
        itemCount: peliculas.length,
        itemBuilder: (context, index) {
          final peli = peliculas[index];
          return Card(
            color: Colors.white,
            elevation: 3,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen
                Expanded(
                  child: Image.network(
                    peli['img'],
                    width: double.infinity,
                    fit: BoxFit.cover,
                    // Manejo de error por si falla la carga web
                    errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.movie, size: 50, color: Colors.grey),
                  ),
                ),
                // Contenido de texto
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Fila 1: Título (Azul Rey)
                      Text(
                        peli['titulo'],
                        style: const TextStyle(
                          color: Color(0xFF003399),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      // Fila 2: Subtítulo Director
                      Text(
                        peli['dir'],
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                        maxLines: 1,
                      ),
                      const SizedBox(height: 4),
                      // Fila 3: Estrellas (Amarillo)
                      Row(
                        children: List.generate(5, (starIndex) {
                          return Icon(
                            starIndex < peli['rate'] ? Icons.star : Icons.star_border,
                            color: const Color(0xFFFFD700), // Amarillo
                            size: 16,
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}