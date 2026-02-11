import 'package:flutter/material.dart';

void main() => runApp(const AppHotel());

class AppHotel extends StatelessWidget {
  const AppHotel({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LosClientes(),
    );
  }
}

class LosClientes extends StatelessWidget {
  const LosClientes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- APPBAR (Guinda y Beige) ---
      appBar: AppBar(
        title: const Text(
          'Hotel Zapata',
          style: TextStyle(color: Color(0xFFF5F5DC)),
        ),
        backgroundColor: const Color(0xFF800020),
        leading: const Icon(Icons.bed, color: Color(0xFFF5F5DC)),
        actions: [
          IconButton(
            icon: const Icon(Icons.build, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.emergency, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      // --- BODY (4 Tarjetas con URL personalizada) ---
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _crearTarjeta(
            'Hotel Zapata', 
            'Vista al mar - \$150 USD', 
            'https://raw.githubusercontent.com/a23308051280743-sudo/imagenes-para-flutter-6toI-fecha-11-FEB-2026/refs/heads/main/hotel1.png'
          ),
          _crearTarjeta(
            'Hotel Zapata', 
            'Ideal para familias - \$100 USD', 
            'https://raw.githubusercontent.com/a23308051280743-sudo/imagenes-para-flutter-6toI-fecha-11-FEB-2026/refs/heads/main/hotel2.png'
          ),
          _crearTarjeta(
            'Hotel Zapata', 
            'Cama extra grande - \$120 USD', 
            'https://raw.githubusercontent.com/a23308051280743-sudo/imagenes-para-flutter-6toI-fecha-11-FEB-2026/refs/heads/main/hotel3.png'
          ),
          _crearTarjeta(
            'Hotel Zapata', 
            'Confort y estilo - \$90 USD', 
            'https://picsum.photos/id/122/200'
          ),
        ],
      ),
    );
  }

  // FUNCIÓN CORREGIDA: Recibe título, subtítulo y la URL de la imagen
  Widget _crearTarjeta(String titulo, String subtitulo, String urlRed) {
    return Card(
      color: const Color(0xFFD7CCC8), // Café claro
      elevation: 5,                  // Sombreado
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: NetworkImage(urlRed), // Imagen desde la red
        ),
        title: Text(
          titulo,
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitulo,
          style: const TextStyle(color: Colors.black87),
        ),
        trailing: const Icon(
          Icons.favorite,
          color: Color(0xFF5D4037), // Café oscuro
        ),
      ),
    );
  }
}