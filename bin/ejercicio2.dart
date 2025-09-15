import 'dart:io';

void main() {

  stdout.write('Ingrese un número entero N: ');
  
    String entrada = stdin.readLineSync() ?? '';
    int n = int.parse(entrada);
    
    if (n <= 0) {
      print('Por favor, ingrese un número entero positivo.');
      return;
    }
    
    int suma = 0;
    for (int i = 1; i <= n; i++) {
      suma += i;
    }
    print('La suma de todos los números desde 1 hasta $n es: $suma');
}