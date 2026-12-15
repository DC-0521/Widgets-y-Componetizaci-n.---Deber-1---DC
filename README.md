# Widgets y Componentización - Deber 1

Proyecto desarrollado en **Flutter** como parte de la asignatura **Programación Móvil**, enfocado en comprender los widgets principales y aplicar la arquitectura **Atomic Design** para crear componentes reutilizables.

## Objetivo de la actividad

Entender qué widgets principales ofrece Flutter y cómo componentizarlos, separando datos, piezas visuales básicas (átomos), componentes compuestos (moléculas) y pantallas (páginas), para evitar la repetición de código y mejorar la organización del proyecto.

## Estructura del proyecto

```text
lib/
├── main.dart                     # Punto de entrada y configuración de MaterialApp / ThemeData
├── models/
│   └── producto.dart             # Modelo de datos inmutable (Producto)
├── datos/
│   └── productos_demo.dart       # Lista constante de productos de prueba
└── ui/
    ├── atoms/                    # Componentes mínimos reutilizables
    │   ├── insignia.dart         # Etiqueta visual para productos en oferta
    │   └── precio_producto.dart  # Formato visual del precio usando el tema global
    ├── molecules/                # Componentes que agrupan átomos y reciben el modelo
    │   └── tarjeta_producto.dart # Tarjeta completa del producto (Card, Stack, Positioned, Row, Column)
    └── pages/                    # Pantallas de la aplicación
        └── catalogo_page.dart    # Vista principal con el listado de tarjetas y notificación SnackBar
```

## Widgets y conceptos aplicados

### 1. Widgets base
- `MaterialApp`: configura la aplicación y su estructura principal.
- `Scaffold`: proporciona la estructura visual de cada pantalla.
- `AppBar`: muestra la barra superior de la aplicación.
- `SingleChildScrollView`: permite desplazarse por el contenido.

### 2. Layout y superposición
- `Column`: organiza los elementos verticalmente.
- `Row`: organiza los elementos horizontalmente.
- `Padding`: establece espacios internos.
- `SizedBox`: define espacios y dimensiones.
- `Spacer`: distribuye el espacio disponible.
- `Card`: crea tarjetas con diseño Material.
- `Stack`: permite superponer widgets.
- `Positioned`: establece la posición de elementos dentro de un `Stack`.

### 3. Interacción y tema
- `IconButton`: permite ejecutar acciones mediante botones con iconos.
- `SnackBar`: muestra notificaciones temporales mediante `ScaffoldMessenger`.
- `ColorScheme.fromSeed`: centraliza y genera la paleta de colores de la aplicación a partir de un color principal.

### 4. Componentización con Atomic Design

Se aplica la metodología **Atomic Design** para organizar los componentes según su responsabilidad:

- **Datos y modelos:** contienen la información de los productos mediante la clase `Producto`.
- **Átomos (Atoms):** son componentes visuales básicos y reutilizables, como `Insignia` y `PrecioProducto`.
- **Moléculas (Molecules):** agrupan varios átomos y otros widgets para formar componentes más completos, como `TarjetaProducto`.
- **Páginas (Pages):** integran los componentes para construir las pantallas de la aplicación, como `CatalogoPage`.

Los átomos reciben tipos de datos simples (`String`, `double`, `Color`), mientras que las moléculas reciben el modelo `Producto` junto con funciones de retorno de llamada (`VoidCallback`).

## Conclusión

La actividad permitió comprender la importancia de los widgets de Flutter y la aplicación de Atomic Design para desarrollar interfaces organizadas, reutilizables y fáciles de mantener. La separación entre modelos, datos, átomos, moléculas y páginas facilita la escalabilidad del proyecto, reduce la duplicación de código y mejora la estructura general de la aplicación.
