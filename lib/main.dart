import 'package:flutter/material.dart';
import 'home_page.dart';
import 'form_page.dart';
import 'summary_page.dart';

void main() {
  runApp(const MyApp());
}

// Widget raíz, solo configura rutas y tema
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Ruta inicial de la app
      initialRoute: '/',
      // Todas las rutas de la app en un solo lugar
      routes: {
        '/': (context) => const HomePage(),
        '/form': (context) => const FormPage(),
        '/summary': (context) => const SummaryPage(),
      },
    );
  }
}
