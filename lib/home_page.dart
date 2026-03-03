import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: ElevatedButton(
          // Al presionar vamos al formulario usando la ruta nombrada
          onPressed: () {
            Navigator.pushNamed(context, '/form');
          },
          child: const Text('Ir al formulario'),
        ),
      ),
    );
  }
}
