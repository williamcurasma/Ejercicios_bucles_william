import 'dart:io';

void main() {
  
  stdout.write('Ingrese un número entero N: ');

    String entrada = stdin.readLineSync() ?? '';
    int n = int.parse(entrada);
    
    if (n <= 0) {
      print('Por favor, ingrese un número entero positivo.');
      return;
    }
    
    List<int> pares = [];
    List<int> impares = [];
    
    int i = 1;
    while (i <= n) {
      if (i % 2 == 0) {
        pares.add(i);  
      } else {
        impares.add(i); 
      }
      i++;
    }
    
    print('\nNúmeros pares entre 1 y $n:');
    print(pares.join(', '));
    
    print('\nNúmeros impares entre 1 y $n:');
    print(impares.join(', '));
    
}