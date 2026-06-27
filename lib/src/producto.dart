abstract class Producto {
  final String _nombre;
  final double _precioBase;
  int _stock;
  final String _codigo;

  Producto({
    required String nombre,
    required double precioBase,
    required int stock,
    required String codigo,
  })  : _nombre = nombre,
        _precioBase = precioBase,
        _stock = stock,
        _codigo = codigo;

  String get nombre => _nombre;
  double get precioBase => _precioBase;
  int get stock => _stock;
  String get codigo => _codigo;

  double calcularPrecioFinal();

  bool reducirStock(int cantidad) {
    if (_stock >= cantidad) {
      _stock -= cantidad;
      return true;
    }
    return false;
  }

  String mostrarDetalle() {
    return 'Código: $_codigo | Precio Base: \$${_precioBase.toStringAsFixed(2)}\n'
        'Stock disponible: $_stock';
  }
}
