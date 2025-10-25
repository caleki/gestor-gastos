import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
void main() async {
  // 1. Asegura que el binding de Flutter esté inicializado
  WidgetsFlutterBinding.ensureInitialized();
  
  // 2. Inicializa Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // Manejo de errores en caso de fallo en la inicialización (opcional pero recomendado)
    print("Error al inicializar Firebase: $e");
    // Puedes mostrar un error a la UI o simplemente detener la ejecución si es crítico
  }
  
  // 3. Inicia la aplicación (tu widget principal)
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestor de Gastos',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Placeholder(), // Reemplaza con tu widget Home
    );
  }
}