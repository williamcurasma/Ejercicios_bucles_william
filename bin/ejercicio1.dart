import 'dart:io';

void main() {
  print("----Tabla de Multiplicar----");

  stdout.write('Ingrese numero: ');
  int numero = int.parse(stdin.readLineSync()!);

  for(int i = 0; i <= 12; i++)
  {
    int resultado = numero * i;
    print('${i.toString().padLeft(2)} × $numero = ${resultado.toString()}');

  }
  }
