import 'package:flutter/material.dart';

void main() => runApp(EntreMigasApp());

class EntreMigasApp extends StatelessWidget {
  const EntreMigasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PanaderiaFilasColumnas(),
    );
  }
}//Fin clase EntreMigasApp


class PanaderiaFilasColumnas extends StatelessWidget {
  const PanaderiaFilasColumnas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar con fondo café, texto blanco centrado e iconos
      appBar: AppBar(
        title: const Text(
          "Entre Migas Ambar Mercado 6J",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.brown[700],
        actions: const [
          Icon(Icons.coffee, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.bakery_dining, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),
      // SafeArea para evitar que el contenido choque con muescas o bordes
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Primera Fila: Tonos Naranja y Amarillo (Calidez)
              Expanded(
                child: Row(
                  children: [
                    _buildBox("Pan Dulce", Colors.orange[300]!, Icons.bakery_dining),
                    _buildBox("Repostería", Colors.amber[200]!, Icons.cake),
                  ],
                ),
              ),
              // Segunda Fila: Tonos Rosados y Verdes (Frutas y Frescura)
              Expanded(
                child: Row(
                  children: [
                    _buildBox("Pasteles", Colors.pink[200]!, Icons.celebration),
                    _buildBox("Orgánico", Colors.lightGreen[300]!, Icons.eco),
                  ],
                ),
              ),
              // Tercera Fila: Tonos Azules y Rojos (Bebidas y Especiales)
              Expanded(
                child: Row(
                  children: [
                    _buildBox("Bebidas Frías", Colors.lightBlue[200]!, Icons.local_cafe),
                    _buildBox("Promociones", Colors.red[300]!, Icons.local_offer),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }//Fin clase PanaderiaFilasColumnas


  // Función reutilizable para crear los contenedores redondeados y separados
  Widget _buildBox(String texto, Color color, IconData icon) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8.0), // Separación entre cuadros
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20.0), // Bordes redondeados
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.black87),
              const SizedBox(height: 8),
              Text(
                texto,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}