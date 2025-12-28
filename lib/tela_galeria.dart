import 'package:flutter/material.dart';
import 'package:projeto_8/item_galeria.dart';

class GaleriaImagens extends StatelessWidget {
  const GaleriaImagens({super.key});

  @override
  Widget build(BuildContext context) {
    final urls = List.generate(12, (i) => 'https://picsum.photos/seed/$i/400');

    return Scaffold(
      appBar: AppBar(title: const Text('Galeria - Etapa 3')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: urls.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            return ItemGaleria(url: urls[index]);
          },
        ),
      ),
    );
  }
}
