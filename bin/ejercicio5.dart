import 'dart:io';

void main() {
  print('=== SISTEMA DE COMPRAS SUPERMERCADO ===');
  print('Ingrese el precio de cada producto (0 para terminar)\n');
  
  double total = 0.0;
  int cantidadProductos = 0;
  
  while (true) {
    stdout.write('Precio del producto ${cantidadProductos + 1}: \$');
    
      String entrada = stdin.readLineSync() ?? '';
      double precio = double.parse(entrada);
      

      if (precio == 0) {
        break;
      }
      
     
      if (precio < 0) {
        print(' Error: El precio no puede ser negativo\n');
        continue;
      }
      
      total += precio;
      cantidadProductos++;
      
      print(' Producto agregado: \$${precio.toStringAsFixed(2)}');
      print('Total parcial: \$${total.toStringAsFixed(2)}\n');
      
  }
  
  print('\n' + '=' * 40);
  print(' RESUMEN DE COMPRA');
  print('=' * 40);
  print('Total de productos: $cantidadProductos');
  print('Total gastado: \$${total.toStringAsFixed(2)}');
  print('=' * 40);
}