import 'producto.dart';

class ProductoDigital extends Producto {
  final double _tamanoMb;
  final String _tipoLicencia;

  ProductoDigital({
    required super.nombre,
    required super.precioBase,
    required super.stock,
    required super.codigo,
    required double tamanoMb,
    required String tipoLicencia,
  })  : _tamanoMb = tamanoMb,
        _tipoLicencia = tipoLicencia;

  double get tamanoMb => _tamanoMb;
  String get tipoLicencia => _tipoLicencia;

  @override
  double calcularPrecioFinal() {
    if (_tipoLicencia == 'Personal') {
      return precioBase * 1.10;
    } else if (_tipoLicencia == 'Empresarial') {
      return precioBase * 1.35;
    }
    return precioBase;
  }

  @override
  String mostrarDetalle() {
    return '${super.mostrarDetalle()}\n'
        'Tamaño: ${_tamanoMb.toStringAsFixed(1)} MB | Licencia: $_tipoLicencia';
  }
}
