import 'package:flutter/material.dart';
import '../models/producto.dart';

const productosDemo = [
  Producto(
    id: 1,
    nombre: 'Teclado Mecánico',
    descripcion: 'Switches rojos con retroiluminación RGB',
    precio: 49.99,
    icono: Icons.keyboard,
    enOferta: true,
  ),
  Producto(
    id: 2,
    nombre: 'Mouse Inalámbrico',
    descripcion: 'Ergonómico, 16000 DPI y batería recargable',
    precio: 29.50,
    icono: Icons.mouse,
  ),
  Producto(
    id: 3,
    nombre: 'Audífonos Studio',
    descripcion: 'Cancelación de ruido y sonido envolvente',
    precio: 79.00,
    icono: Icons.headphones,
    enOferta: true,
  ),
];