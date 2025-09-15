import 'dart:io';

void main() {
  print('=== SISTEMA DE PRÉSTAMO BIBLIOTECA ===\n');
  
  List<String> librosPrestados = [];
  
  while (true) {
    stdout.write('Ingrese el título del libro: ');
    String titulo = stdin.readLineSync()?.trim() ?? '';
    
    if (titulo.isEmpty) {
      print(' El título no puede estar vacío\n');
      continue;
    }
    
    librosPrestados.add(titulo);
    print('✅ Libro registrado: "$titulo"');
    print('Total de libros: ${librosPrestados.length}\n');
    
    while (true) {
      stdout.write('¿Deseas registrar otro libro? (s/n): ');
      String respuesta = stdin.readLineSync()?.toLowerCase().trim() ?? '';
      
      if (respuesta == 'n' || respuesta == 'no') {
        print('\n' + '=' * 40);
        print('📚 PRÉSTAMO REGISTRADO EXITOSAMENTE');
        print('=' * 40);
        
        if (librosPrestados.isNotEmpty) {
          print('Libros prestados:');
          for (int i = 0; i < librosPrestados.length; i++) {
            print('${i + 1}. ${librosPrestados[i]}');
          }
        }
        
        print('\nTotal de libros: ${librosPrestados.length}');
        print('¡Gracias por usar el sistema!');
        return; 
      }
      else if (respuesta == 's' || respuesta == 'si') {
        print(''); 
        break; 
      }
      else {
        print(' Por favor ingrese "s" para sí o "n" para no\n');
      }
    }
  }
}