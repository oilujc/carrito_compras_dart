import 'producto.dart';

class ProductoFisico extends Producto {
  final double _pesoKg;
  final double _envio;

  ProductoFisico({
    required super.nombre,
    required super.precioBase,
    required super.stock,
    required super.codigo,
    required double pesoKg,
    required double envio,
  })  : _pesoKg = pesoKg,
        _envio = envio;

  double get pesoKg => _pesoKg;
  double get envio => _envio;

  @override
  double calcularPrecioFinal() {
    return precioBase + (precioBase * 0.21) + _envio;
  }

  @override
  String mostrarDetalle() {
    return '${super.mostrarDetalle()}\n'
        'Peso: ${_pesoKg.toStringAsFixed(1)} kg | Envío: \$${_envio.toStringAsFixed(2)}';
  }
}
