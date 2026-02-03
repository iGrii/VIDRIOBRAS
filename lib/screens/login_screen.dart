import 'package:flutter/material.dart';
import 'servicios_screen.dart';

class LoginScreen extends StatelessWidget {
  final String origen;

  const LoginScreen({super.key, required this.origen});

  // 🎨 COLORES
  static const Color celeste = Color(0xFF79BDDD);
  static const Color rojo = Color(0xFF9D2612);
  static const Color amarillo = Color(0xFFF5C542);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== HEADER =====
            Container(
              height: 220,
              width: double.infinity,
              decoration: const BoxDecoration(color: celeste),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Image.asset('assets/images/rojo.png', height: 50),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ===== TITULO =====
            const Text(
              'Iniciar Sesión',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: rojo,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Acceso a $origen',
              style: const TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 25),

            // ===== EMAIL =====
            _input(hint: 'Email', icon: Icons.email),

            const SizedBox(height: 15),

            // ===== PASSWORD =====
            _input(hint: 'Contraseña', icon: Icons.lock, isPassword: true),

            const SizedBox(height: 30),

            // ===== BOTÓN INGRESAR =====
            SizedBox(
              width: 200,
              height: 45,
              child: ElevatedButton(
                onPressed: () {
                  if (origen == 'Operaciones') {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ServiciosScreen(),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: rojo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Ingresar',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== INPUT =====
  Widget _input({
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.black54),
          hintText: hint,
          filled: true,
          fillColor: celeste.withOpacity(0.25),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
