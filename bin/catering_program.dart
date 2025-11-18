import 'dart:io';

import 'package:catering_program/services/catering_program.dart';

void main(List<String> arguments) {
  bool runningProgram = true;

  var service = CateringProgram();

  while (runningProgram) {
    print('\n=============================================');
    print('             Vante Catering System           ');
    print('=============================================');
    print('1. Input pesanan baru');
    print('2. Lihat semua pelanggan');
    print('3. Pelunasan pembayaran');
    print('0. Keluar');
    stdout.write('Pilih menu (0-3): ');
    int choice = int.parse(stdin.readLineSync() ?? '');

    switch (choice) {
      case 1:
        service.handleNewOrder();
        break;
      case 2:
        service.showAllCustomers();
        break;
      case 3:
        service.handleSettlement();
      case 0:
        print('Terima kasih telah menggunakan Vante Catering System!');
        runningProgram = false;
        break;
      default:
        print('Pilihan tidak valid. Silakan coba lagi.');
    }
  }
}
