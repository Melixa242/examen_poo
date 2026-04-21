import 'package:args/args.dart';
import 'package:melixa_tapia_prueba2/vehiculo.dart';

const String version = '0.0.1';


void main(List<String> arguments) {
 void main() {
   Vehiculo automovil = Vehiculo(
     'automovil',
     4,
     5300,
     80,
     2025,
     TipoVehiculo.automovil,
     true,
   );

   Vehiculo Motocicleta = Vehiculo(
     'Motocicleta',
     2,
     30,
     50,
     2024,
     TipoVehiculo.motocicleta,
     true,
   );
   Vehiculo camioneta = Vehiculo(
     'Camioneta',
     4,
     5200,
     100,
     2005,
     TipoVehiculo.camioneta,
     false,
   );

   SistemaVehiculo sistemaSolar = SistemaVehiculo();
   sistemaSolar.agregarVehiculo(camioneta);
   sistemaSolar.agregarVehiculo(automovil);
   sistemaSolar.agregarVehiculo(Motocicleta);

   sistemaSolar.mostrarVehiculo();
 }


}
