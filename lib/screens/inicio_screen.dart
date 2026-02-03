import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'login_screen.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ===== FONDO DECORATIVO =====

          // Fondo inferior izquierdo
          Positioned(
            bottom: -160,
            left: 0,
            child: Transform.rotate(
              angle: -50 * (math.pi / 180),
              child: Image.asset(
                'assets/images/celeste.png',
                width: 250,
              ),
            ),
          ),

          // Fondo superior derecho
          Positioned(
            top: -100,
            right: -100,
            child: Transform.rotate(
              angle: 150 * (math.pi / 180),
              child: Image.asset(
                'assets/images/celeste.png',
                width: 250,
              ),
            ),
          ),

          // ===== CONTENIDO PRINCIPAL =====
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/rojo.png',
                    height: 120,
                  ),

                  const SizedBox(height: 50),

                  _boton(
                    context,
                    texto: 'OPERACIONES',
                    color: const Color(0xFF7EC8E3),
                    origen: 'Operaciones',
                  ),

                  const SizedBox(height: 20),

                  _boton(
                    context,
                    texto: 'ALMACÉN',
                    color: const Color(0xFFB5391A),
                    origen: 'Almacén',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _boton(
    BuildContext context, {
    required String texto,
    required Color color,
    required String origen,
  }) {
    return SizedBox(
      width: 220,
      height: 55,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => LoginScreen(origen: origen),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          texto,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}