import 'dart:io';

void main() {
  print('=== Program Penentu Bilangan Prima ===\n');

  while (true) {
    stdout.write('Masukkan Angka: ');
    String? input = stdin.readLineSync();
    int? angka = int.tryParse(input ?? '');

    if (angka == null) {
      print('input tidak valid. coba lagi');
    } else {
      if (prima(angka)) {
        print('$angka bilangan prima');
      } else {
        print('$angka bukan bilangan prima');
      }
    }
    stdout.write('cek angka lain? (y/n): ');
    String? lanjut = stdin.readLineSync();

    if (lanjut == null || lanjut.toLowerCase() == 'n') {
      print('Program Selesai');
      break;
    }

    print('');
  }
}

bool prima(int n) {
  if (n < 2) {
    return false;
  }

  for (int i = 2; i <= n~/ 2; i++) {
    if (n % i == 0) {
      return false;
    }
  }
  return true;
}