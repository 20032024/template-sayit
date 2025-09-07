import 'package:flutter/material.dart';

class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // Regresa a la pantalla anterior
          },
        ),
        title: const Text(
          'Animals',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 16.0),
            const Text(
              'Cat',
              style: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32.0),
            Container(
              width: double.infinity,
              height: 250.0,
              decoration: BoxDecoration(
                color: Colors.orange[200],
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: const Center(
                child: Icon(Icons.image, size: 80.0, color: Colors.white),
              ),
            ),
            const SizedBox(height: 48.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildActionButton(
                  icon: Icons.volume_up,
                  onPressed: () {
                    // Lógica para reproducir el audio
                  },
                ),
                const SizedBox(width: 32.0),
                _buildActionButton(
                  icon: Icons.mic,
                  onPressed: () {
                    // Lógica para grabar la voz
                  },
                ),
              ],
            ),
            const Spacer(), // Ocupa el espacio restante
            ElevatedButton(
              onPressed: () {
                // Lógica para enviar la respuesta
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF18F42),
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 100.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: const Text(
                'Enviar',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 40.0),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 80.0,
      height: 80.0,
      decoration: BoxDecoration(
        color: Colors.orange[200],
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: IconButton(
        icon: Icon(icon, size: 40.0, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}
