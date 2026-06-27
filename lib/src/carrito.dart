import 'producto.dart';
import 'producto_fisico.dart';

class Carrito {
  final List<Producto> _productos;

  Carrito({List<Producto>? productos})
      : _productos = productos ?? [] {
    for (final producto in _productos) {
      producto.reducirStock(1);
    }
  }

  bool agregarProducto(Producto producto) {
    if (producto.stock <= 0) {
      return false;
    }

    producto.reducirStock(1);
    _productos.add(producto);
    return true;
  }

  bool eliminarProducto(String codigo) {
    final index = _productos.indexWhere((p) => p.codigo == codigo);
    if (index == -1) return false;
    _productos.removeAt(index);
    return true;
  }

  Producto? buscarProducto(String codigo) {
    try {
      return _productos.firstWhere((p) => p.codigo == codigo);
    } catch (_) {
      return null;
    }
  }

  double calcularTotal() {
    return _productos.fold(0, (total, p) => total + p.calcularPrecioFinal());
  }

  void mostrarCarrito() {
    if (_productos.isEmpty) {
      print('El carrito está vacío.');
      return;
    }

    print('CARRITO DE COMPRAS\n');
    print('-----------------------------------');

    for (final producto in _productos) {
      final tipo = producto is ProductoFisico ? 'Producto Físico' : 'Producto Digital';
      print('$tipo: ${producto.nombre}');
      print(producto.mostrarDetalle());
      print('Precio Final: \$${producto.calcularPrecioFinal().toStringAsFixed(2)}');
      print('');
    }

    print('-----------------------------------');
    print('TOTAL A PAGAR: \$${calcularTotal().toStringAsFixed(2)}');
  }
}
