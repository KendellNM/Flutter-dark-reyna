import 'package:flutter/material.dart';
import '../main.dart';
import 'login_page.dart';
import 'config_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = MyThemeController.of(context);
    final bool isDark = controller?.isDarkMode ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Themes'),
        centerTitle: true,
        actions: [
          Switch(
            value: isDark,
            onChanged: (value) => controller?.toggleTheme(value),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isDark ? '🌙 Modo Oscuro Activado' : '☀️ Modo Claro Activado',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.login),
              label: const Text('Ir al Login'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              icon: const Icon(Icons.settings),
              label: const Text('Ir a Configuración'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ConfigPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
