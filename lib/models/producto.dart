import 'package:flutter/material.dart';

class Producto {
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final IconData icono;
  final bool enOferta;

  const Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.icono,
    this.enOferta = false,
  });
}