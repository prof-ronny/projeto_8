import 'package:flutter/material.dart';

class ItemGaleria extends StatefulWidget {
  final String url;
  const ItemGaleria({super.key, required this.url});

  @override
  State<ItemGaleria> createState() => _ItemGaleriaState();
}

class _ItemGaleriaState extends State<ItemGaleria> {
  bool favorito = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Imagem ${favorito ? "favorita" : "não favorita"}',
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(widget.url, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Tooltip(
              message: favorito
                  ? 'Remover dos favoritos'
                  : 'Adicionar aos favoritos',
              child: IconButton(
                icon: Icon(
                  favorito ? Icons.favorite : Icons.favorite_border,
                  color: Colors.redAccent,
                ),
                onPressed: () {
                  setState(() => favorito = !favorito);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
