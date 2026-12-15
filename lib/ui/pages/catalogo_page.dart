import 'package:flutter/material.dart';
import '../../datos/productos_demo.dart';
import '../molecules/tarjeta_producto.dart';

class CatalogoPage extends StatelessWidget {
  const CatalogoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de Productos')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: productosDemo.map((p) {
            return TarjetaProducto(
              producto: p,
              onAgregar: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${p.nombre} agregado al carrito')),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}