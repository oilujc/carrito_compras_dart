import 'dart:io';
import 'package:carrito_compras/carrito_compras.dart';

final productosDisponibles = <Producto>[
  ProductoFisico(
    nombre: 'Teclado Mecánico',
    precioBase: 89.99,
    stock: 15,
    codigo: 'TEC-001',
    pesoKg: 1.2,
    envio: 5.99,
  ),
  ProductoFisico(
    nombre: 'Mouse Inalámbrico',
    precioBase: 29.99,
    stock: 5,
    codigo: 'MOU-002',
    pesoKg: 0.3,
    envio: 3.99,
  ),
  ProductoFisico(
    nombre: 'Monitor 24"',
    precioBase: 199.99,
    stock: 3,
    codigo: 'MON-003',
    pesoKg: 4.5,
    envio: 15.99,
  ),
  ProductoDigital(
    nombre: 'Curso de Dart Avanzado',
    precioBase: 49.99,
    stock: 999,
    codigo: 'CUR-101',
    tamanoMb: 2500.0,
    tipoLicencia: 'Personal',
  ),
  ProductoDigital(
    nombre: 'Licencia Windows 11 Pro',
    precioBase: 139.99,
    stock: 50,
    codigo: 'LIC-202',
    tamanoMb: 5200.0,
    tipoLicencia: 'Empresarial',
  ),
  ProductoDigital(
    nombre: 'Pack de Iconos UI',
    precioBase: 19.99,
    stock: 200,
    codigo: 'ICO-303',
    tamanoMb: 150.0,
    tipoLicencia: 'Personal',
  ),
];

void main() {
  final carrito = Carrito();

  while (true) {
    _mostrarMenu();
    final opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        _mostrarProductos();
        break;
      case '2':
        _agregarProducto(carrito);
        break;
      case '3':
        _eliminarProducto(carrito);
        break;
      case '4':
        _buscarProducto(carrito);
        break;
      case '5':
        carrito.mostrarCarrito();
        break;
      case '6':
        _mostrarTotal(carrito);
        break;
      case '7':
        print('Saliendo...');
        return;
      default:
        print('Opción no válida.');
    }

    print('');
  }
}

void _mostrarMenu() {
  print('═══════════════════════════════════');
  print('       CARRITO DE COMPRAS       ');
  print('═══════════════════════════════════');
  print('1. Ver productos disponibles');
  print('2. Agregar producto al carrito');
  print('3. Eliminar producto del carrito');
  print('4. Buscar producto en el carrito');
  print('5. Mostrar carrito');
  print('6. Calcular total');
  print('7. Salir');
  print('═══════════════════════════════════');
  stdout.write('Seleccione una opción: ');
}

void _mostrarProductos() {
  print('\nPRODUCTOS DISPONIBLES\n');
  for (final p in productosDisponibles) {
    final tipo = p is ProductoFisico ? 'Fisico' : 'Digital';
    print('$tipo | ${p.codigo} | ${p.nombre} | \$${p.precioBase.toStringAsFixed(2)} | Stock: ${p.stock}');
  }
}

void _agregarProducto(Carrito carrito) {
  _mostrarProductos();
  stdout.write('\nCódigo del producto a agregar: ');
  final codigo = stdin.readLineSync()?.trim().toUpperCase();

  if (codigo == null || codigo.isEmpty) {
    print('Código inválido.');
    return;
  }

  final producto = productosDisponibles.cast<Producto?>().firstWhere(
    (p) => p!.codigo.toUpperCase() == codigo,
    orElse: () => null,
  );

  if (producto == null) {
    print('Producto no encontrado.');
    return;
  }

  if (carrito.agregarProducto(producto)) {
    print('${producto.nombre} agregado al carrito.');
  } else {
    print('Error al agregar ${producto.nombre}: Stock insuficiente.');
  }
}

void _eliminarProducto(Carrito carrito) {
  stdout.write('Código del producto a eliminar: ');
  final codigo = stdin.readLineSync()?.trim().toUpperCase();

  if (codigo == null || codigo.isEmpty) {
    print('Código inválido.');
    return;
  }

  if (carrito.eliminarProducto(codigo)) {
    print('Producto eliminado del carrito.');
  } else {
    print('Producto no encontrado en el carrito.');
  }
}

void _buscarProducto(Carrito carrito) {
  stdout.write('Código del producto a buscar: ');
  final codigo = stdin.readLineSync()?.trim().toUpperCase();

  if (codigo == null || codigo.isEmpty) {
    print('Código inválido.');
    return;
  }

  final producto = carrito.buscarProducto(codigo);
  if (producto != null) {
    print('\n${producto.nombre}');
    print(producto.mostrarDetalle());
    print('Precio Final: \$${producto.calcularPrecioFinal().toStringAsFixed(2)}');
  } else {
    print('Producto no encontrado en el carrito.');
  }
}

void _mostrarTotal(Carrito carrito) {
  print('\nTOTAL A PAGAR: \$${carrito.calcularTotal().toStringAsFixed(2)}');
}
