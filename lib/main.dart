import 'package:estudio_juridico/firebase_options.dart';
import 'package:estudio_juridico/home_screen.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  // Asegura que los bindings de Flutter estén inicializados antes de cualquier otra cosa.
  WidgetsFlutterBinding.ensureInitialized();
  // Inicializa Firebase usando el archivo de configuración generado automáticamente.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const EstudioJuridicoApp());
}

class EstudioJuridicoApp extends StatelessWidget {
  const EstudioJuridicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estudio Jurídico',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Usamos un color sobrio y profesional (Azul Marino / Gris)
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
        useMaterial3: true,
        // Tipografía profesional (Lato es muy legible para webs corporativas)
        textTheme: GoogleFonts.latoTextTheme(),
      ),
      home: const HomeScreen(),
    );
  }
}
