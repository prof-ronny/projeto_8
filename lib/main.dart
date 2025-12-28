import 'package:flutter/material.dart';
import 'package:projeto_8/tela_galeria.dart';

void main() {
  runApp(const MidiaIconeApp());
}

class MidiaIconeApp extends StatelessWidget {
  const MidiaIconeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mídia e Ícones',
      theme: ThemeData(useMaterial3: true),
      home: const GaleriaImagens(),
      //home: const TelaImagensBasica(),
    );
  }
}

class TelaImagensBasica extends StatelessWidget {
  const TelaImagensBasica({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Imagens - Etapa 1')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Imagem local (asset)
            Image.asset(
              'assets/images/logo_flutter.png',
              width: 120,
              height: 120,
            ),
            const SizedBox(height: 24),
            // Imagem da internet (network)
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(
                'https://picsum.photos/400',
                width: 400,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
