import 'package:flutter/material.dart';
import 'package:sayit/screens/detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = ['TODO', 'EN CURSO', 'FINALIZADOS'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            pinned: true,
            title: _buildSearchBar(),
            toolbarHeight: 80.0,
            floating: true,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategoryFilters(),
                  const SizedBox(height: 24.0),
                  _buildSection('Animales'),
                  const SizedBox(height: 24.0),
                  _buildSection('Ropa'),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: Colors.grey),
          hintText: 'Buscar',
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return SizedBox(
      height: 40.0,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final isSelected = index == 0; // Ejemplo: 'TODO' seleccionado
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Chip(
              label: Text(categories[index]),
              backgroundColor: isSelected
                  ? Colors.orange[200]
                  : Colors.grey[200],
              labelStyle: TextStyle(
                color: isSelected ? Colors.black : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          );
        },
      ),
    );
  }

  // ... tu código anterior

  Widget _buildSection(String title) {
    // Simula tus datos de forma dinámica. Podrían venir de una lista.
    final List<Map<String, String>> data = title == 'Animales'
        ? [
            {'title': 'Aves', 'progress': '1/20'},
            {'title': 'Insectos', 'progress': '5/15'},
          ]
        : [
            {'title': 'invierno', 'progress': '7/20'},
            {'title': 'verano', 'progress': '13/20'},
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                // Lógica para navegar a 'Ver más'
              },
              child: const Text(
                'Ver más',
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16.0),
        SizedBox(
          height: 180.0,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: data.length, // Usa la longitud de los datos
            itemBuilder: (context, index) {
              // Envuelve cada tarjeta en un GestureDetector
              return GestureDetector(
                onTap: () {
                  // Navegación con datos dinámicos
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailScreen(
                        title:
                            data[index]['title']!, // Pasa el título de la tarjeta
                        progress: data[index]['progress']!, // Pasa el progreso
                      ),
                    ),
                  );
                },
                child: _buildCard(title, index),
              );
            },
          ),
        ),
      ],
    );
  }
  // ...

  Widget _buildCard(String section, int index) {
    return Container(
      width: 150.0, // Ancho de cada tarjeta
      margin: const EdgeInsets.only(right: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100.0,
            decoration: BoxDecoration(
              color: Colors.orange[100],
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16.0),
              ),
            ),
            child: const Center(
              child: Icon(Icons.image, size: 50.0, color: Colors.grey),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // Ejemplo de texto dinámico
                  section == 'Animales'
                      ? (index == 0 ? 'Aves' : 'Insectos')
                      : (index == 0 ? 'invierno' : 'verano'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4.0),
                Text(
                  section == 'Animales'
                      ? (index == 0 ? '1/20' : '5/15')
                      : (index == 0 ? '7/20' : '13/20'),
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.apps), label: 'Categories'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
      currentIndex: 0,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        // Lógica para cambiar de pantalla
      },
    );
  }
}
