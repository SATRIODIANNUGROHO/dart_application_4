import 'dart:io';

void main() {
  // Percabangan (Decision Making) untuk validasi input
  stdout.write('Masukkan bilangan bulat non-negatif: ');
  var input = stdin.readLineSync();
  
  if (input == null || input.isEmpty) {
    print('Input tidak boleh kosong.');
    return; // Keluar dari program jika input kosong
  }
  
  var bilangan = int.tryParse(input);
  
  if (bilangan == null) {
    print('Input tidak valid. Masukkan hanya angka.');
    return; // Keluar jika bukan angka
  }
  
  if (bilangan < 0) {
    print('Faktorial hanya berlaku untuk bilangan non-negatif.');
    return; // Keluar jika angka negatif
  }
  
  // Kasus dasar: faktorial 0 adalah 1
  if (bilangan == 0) {
    print('Faktorial dari 0 adalah 1.');
    return;
  }
  
  // Inisialisasi variabel untuk menyimpan hasil
  int faktorial = 1;
  
  // Perulangan (Looping) untuk menghitung faktorial
  // Loop akan berjalan dari 1 hingga bilangan yang dimasukkan
  for (int i = 1; i <= bilangan; i++) {
    faktorial *= i; // faktorial = faktorial * i
  }
  
  // Tampilkan hasil
  print('Faktorial dari $bilangan adalah $faktorial.');
}