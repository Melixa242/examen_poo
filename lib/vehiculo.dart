enum TipoVehiculo { camioneta,
  motocicleta,
  automovil
}

class Vehiculo {
  static const double NUEVO = 2020;
  static const double PESOALTO = 1500;

  final String? _nombre;
  final int _cantidadRuedas;
  final double _peso;
  final double velocidadMaxima;
  final int _anoFabricacion;
  final TipoVehiculo _tipo;
  final  bool _disponibleVenta;

  Vehiculo(
      this._nombre,
      this._cantidadRuedas,
      this._peso,
      this.velocidadMaxima,
      this._anoFabricacion,
      this._tipo,
      this._disponibleVenta
      );

  void imprimir() {
    print('Nombre: $_nombre');
    print('Cantidad de Ruedas: $_cantidadRuedas');
    print('peso: $_peso');
    print('Velocidad Maxima: $velocidadMaxima');
    print('Año de Fabricación: $_anoFabricacion');
    print('Tipo de Vehículo: $_tipo');
    print('Disponible para Venta: $_disponibleVenta');
  }}

class ServicioVehiculo{

  double calcularRelacion(Vehiculo vehi){
    return vehi.velocidadMaxima/vehi._peso;
  }

  bool esModerno(Vehiculo vehi) {
    if (vehi._anoFabricacion > Vehiculo.NUEVO) {
      return true;
    }
    return false;
  }

  String esLiviano(Vehiculo vehi) {
    if (vehi._peso < Vehiculo.PESOALTO) {
      return 'ES LIVIANO $vehi';
    }
    return 'NO ES LIVIANO $vehi';
  }

  void contar(Vehiculo vehi, int cont) {
    if (vehi._anoFabricacion > Vehiculo.NUEVO)
      cont++;
    print("Cantidad: $cont");
  }

}

class SistemaVehiculo{
  final List<Vehiculo> vehiculos=[];
  final ServicioVehiculo servicio = ServicioVehiculo();

  void agregarVehiculo(Vehiculo vehi){
    vehiculos.add(vehi);
  }


  void mostrarVehiculo() {
    for (var vehiculo in vehiculos) {
      vehiculo.imprimir();
      print('*********************************************************');
      print('Peso: ${servicio.calcularRelacion(vehiculo)}');
      print('¿Es Moderno?: ${servicio.esModerno(vehiculo)}');
      print('¿Es Liviano?: ${servicio.esLiviano(vehiculo)}');
      print('¿Es Liviano?: ${servicio.contar(vehiculo,4)}');
      print('*********************************************************');
    }

  }


}
