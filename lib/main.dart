import 'package:flutter/material.dart';
import 'screens/map_screen.dart'; // Ajusta esta ruta según tus carpetas

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mapa de Sismos',
      theme: ThemeData(
        primarySwatch: Colors.red, // Un tema acorde a la app de sismos
      ),
      home: PantallaMapa(), // Llamamos al mapa como pantalla principal
    );
  }
}