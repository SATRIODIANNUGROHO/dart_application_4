import 'dart:io';
import 'dart:math';

void main() {
  // 1. Persiapan Game
  // Hasilkan angka rahasia antara 1 dan 100
  final random = Random();
  int angkaRahasia = random.nextInt(100) + 1; // Menghasilkan angka 1 sampai 100
  
  int tebakan;
  int jumlahTebakan = 0;
  bool menang = false;
  
  print('Selamat datang di Game Tebak Angka!');
  print('Saya sudah memilih angka antara 1 dan 100.');
  
  // 2. Perulangan (while loop) untuk permainan
  // Loop akan terus berjalan sampai Anda menang (menang == true)
  while (!menang) {
    stdout.write('Masukkan tebakan Anda: ');
    var input = stdin.readLineSync();
    
    // Percabangan (Decision Making) untuk validasi
    if (input == null || input.isEmpty) {
      print('Input tidak boleh kosong.');
      continue; // Lanjut ke iterasi berikutnya
    }
    
    tebakan = int.tryParse(input) ?? 0; // Mengubah input menjadi integer
    jumlahTebakan++;
    
    // Percabangan (Decision Making) untuk memberikan petunjuk dan menang
    if (tebakan == 0) {
        print('Masukkan angka yang valid.');
        continue;
    } else if (tebakan < angkaRahasia) {
      print('Terlalu kecil! Coba lagi.');
    } else if (tebakan > angkaRahasia) {
      print('Terlalu besar! Coba lagi.');
    } else {
      // Kondisi menang
      menang = true; 
      print('');
      print('SELAMAT! Anda benar!');
      print('Angka rahasia adalah $angkaRahasia.');
      print('Anda menebak sebanyak $jumlahTebakan kali.');
    }
  }
}