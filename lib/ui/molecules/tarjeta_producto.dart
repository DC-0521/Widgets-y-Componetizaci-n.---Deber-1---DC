import 'package:flutter/material.dart';
import '../../models/producto.dart';
import '../atoms/insignia.dart';
import '../atoms/precio_producto.dart';

class TarjetaProducto extends StatelessWidget {
  const TarjetaProducto({
    super.key,
    required this.producto,
    required this.onAgregar,
  });

  final Producto producto;
  final VoidCallback onAgregar;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 120,
                width: double.infinity,
                color: tema.colorScheme.primaryContainer,
                child: Icon(
                  producto.icono,
                  size: 60,
                  color: tema.colorScheme.primary,
                ),
              ),
              if (producto.enOferta)
                const Positioned(
                  top: 8,
                  right: 8,
                  child: Insignia(texto: 'Oferta'),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(producto.descripcion),
                const SizedBox(height: 8),
                Row(
                  children: [
                    PrecioProducto(precio: producto.precio),
                    const Spacer(),
                    IconButton(
                      onPressed: onAgregar,
                      icon: const Icon(Icons.add_shopping_cart),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}