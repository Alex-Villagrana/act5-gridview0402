import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const ZonSkateshopApp());
}

class ZonSkateshopApp extends StatelessWidget {
  const ZonSkateshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZON Skateshop',
      theme: ThemeData(
        // Tipografía más urbana
        fontFamily: 'sans-serif',
        scaffoldBackgroundColor: Colors.white, // Fondo Blanco solicitado
        useMaterial3: true,
      ),
      home: const GalleryPage(),
    );
  }
}

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // --- LISTA DE 14 PRODUCTOS DE SKATE ---
    final List<Map<String, dynamic>> skateItems = [
      {
        'title': 'ELEMENT SKATE',
        'subtitle': 'Tabla de arce canadiense 8.0" con concavidad media.',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/elementsakte.jpg',
      },
      {
        'title': 'SANTA CRUZ SKATE',
        'subtitle': 'Tabla de skate 8.0" con concavidad media.',
        'rating': 4,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/santacruzskate.webp',
      },
      {
        'title': 'SKATE CHESS',
        'subtitle': 'Tabla de skate con diseño de cuadros8.0" con concavidad media.',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/saktecuadros.webp',
      },
      {
        'title': 'SKATE VEGETA',
        'subtitle': 'Tabla de skate de dragon ball 8.0" con concavidad media.',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/skatevegeta.png',
      },
      {
        'title': 'BILLABONG',
        'subtitle': 'Sudadera vintage',
        'rating': 4,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/billabong.webp',
      },
      {
        'title': 'AMERICAN ARROGANT ZIP',
        'subtitle': 'Sudadera vintage',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/tapouzip.jpg',
      },
      {
        'title': 'AMERICAN ARROGANT',
        'subtitle': 'Camisa vintage',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/tapou.jpg',
      },
      {
        'title': 'CAMISA INDEPENDENT',
        'subtitle': 'Camisa vintage',
        'rating': 4,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/independent.webp',
      },
      {
        'title': 'SKATE SHOES VANS',
        'subtitle': 'Suela vulcanizada con refuerzo en la puntera.',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/vans.webp',
      },
      {
        'title': 'SKATE SHOES VANS',
        'subtitle': 'Suela vulcanizada con refuerzo en la puntera.',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/vanspro.jpg',
      },
      {
        'title': 'JNCO JEANS 7DICE',
        'subtitle': 'Pantalon Baggy vintage',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/yinco.webp',
      },
      {
        'title': 'JNCO JEANS 3skulls',
        'subtitle': 'Pantalon Baggy vintage',
        'rating': 4,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/yincopro.jfif',
      },
      {
        'title': 'JNCO JEANS CROWN',
        'subtitle': 'Pantalon Baggy vintage',
        'rating': 5,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/jncopro2.webp',
      },
      {
        'title': 'JNCO JEANS BIG CROWN ',
        'subtitle': 'Pantalon Baggy vintage',
        'rating': 4,
        'imageUrl': 'https://raw.githubusercontent.com/Alex-Villagrana/imagen_act11/refs/heads/main/jncocrown.webp',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: const Color(0xFF8B0000), // Rojo Oscuro solicitado
        centerTitle: true,
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text(
          'ZON • CATALOGO SKATE',
          style: TextStyle(
            fontSize: 14,
            letterSpacing: 3.0,
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(15.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.0,
                mainAxisSpacing: 12.0,
                childAspectRatio: 0.65, // Ajustado para que quepa texto y estrellas
              ),
              itemCount: skateItems.length,
              itemBuilder: (context, index) {
                return ProductGridTile(item: skateItems[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ProductGridTile extends StatelessWidget {
  final Map<String, dynamic> item;

  const ProductGridTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => HapticFeedback.lightImpact(),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              // Fix: Replaced deprecated 'withOpacity' with 'Color.fromRGBO'
              color: const Color.fromRGBO(0, 0, 0, 0.05), // 0.05 opacity
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGEN
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10.0)),
              child: AspectRatio(
                aspectRatio: 1.0,
                child: Image.network(
                  item['imageUrl'],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: const Color(0xFFEEEEEE),
                    child: const Icon(Icons.skateboarding, color: Colors.grey),
                  ),
                ),
              ),
            ),
            
            // CONTENIDO
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.0,
                      color: Color(0xFF212121),
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < item['rating'] ? Icons.star : Icons.star_border,
                        color: const Color(0xFFC62828), // Estrellas en Rojo
                        size: 12.0,
                      );
                    }),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item['subtitle'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.0,
                      color: Color(0xFF757575),
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}