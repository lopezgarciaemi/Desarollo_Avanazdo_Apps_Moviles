import 'package:flutter/material.dart';

class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Recibimos todos los datos que mandó el formulario
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final nombre = args['nombre'];
    final edad = args['edad'];
    final correo = args['correo'];
    final telefono = args['telefono'];
    final ciudad = args['ciudad'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumen'),
        backgroundColor: Colors.teal.shade200,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          // start para que todo quede alineado a la izquierda y se vea ordenado
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Datos del formulario',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Cada dato en su propia fila con su etiqueta en negrita
            _datoFila('Nombre', nombre),
            _datoFila('Edad', edad),
            _datoFila('Correo', correo),
            _datoFila('Teléfono', telefono),
            _datoFila('Ciudad', ciudad),

            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Regresar'),
            ),
            const SizedBox(height: 12),

            // Este regresa directo al inicio sin pasar por el formulario
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Volver al Inicio'),
            ),
          ],
        ),
      ),
    );
  }

  // Función auxiliar para no repetir el mismo código en cada dato
  Widget _datoFila(String etiqueta, String valor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            '$etiqueta: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(valor, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
