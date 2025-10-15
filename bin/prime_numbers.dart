import 'dart:io';
import 'dart:math';

void main() {
  stdout.write('Masukkan bilangan bulat positif: ');
  var input = stdin.readLineSync();
  
  if (input == null || input.isEmpty) {
    print('Input tidak valid.');
    return;
  }
  
  var bilangan = int.tryParse(input);
  
  // Percabangan (Decision Making) untuk validasi awal
  if (bilangan == null || bilangan <= 0) {
    print('Masukkan hanya bilangan bulat positif.');
    return;
  }
  
  // Kasus khusus untuk 1 dan 2
  if (bilangan == 1) {
    print('$bilangan bukan bilangan prima.');
    return;
  }
  
  if (bilangan == 2) {
    print('$bilangan adalah bilangan prima.');
    return;
  }
  
  // Asumsi awal: Bilangan tersebut adalah prima
  bool isPrima = true;
  
  // Perulangan (Looping) untuk pengujian
  // Cukup cek hingga akar kuadrat dari bilangan (efisiensi)
  int batas = sqrt(bilangan).toInt();
  
  // Loop dimulai dari 2 karena semua bilangan habis dibagi 1
  for (int i = 2; i <= batas; i++) {
    // Percabangan (if statement) untuk kondisi bukan prima
    if (bilangan % i == 0) {
      isPrima = false; // Temukan pembagi, maka itu BUKAN prima
      break; // Hentikan perulangan, tidak perlu cek lagi
    }
  }
  
  // Tampilkan hasil akhir
  if (isPrima) {
    print('$bilangan adalah bilangan prima.');
  } else {
    print('$bilangan bukan bilangan prima.');
  }
}