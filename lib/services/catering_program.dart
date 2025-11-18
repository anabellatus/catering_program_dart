import 'dart:io';

import 'package:catering_program/models/customer.dart';
import 'package:catering_program/models/order.dart';

class CateringProgram {
  List<Order> orders = [];

  var foodMenuItems = {
    'Nasi Goreng': 15000,
    'Nasi Kuning': 12000,
    'Tumis Sawi': 10000,
    'Salad Buah': 8000,
  };

  CateringProgram() {
    seedData();
  }

  void seedData() {
    final cust1 = Customer(
      name: 'Ana',
      orderDate: '14-11-2025',
      deliveryDate: '15-11-2025',
      deliveryOption: DeliveryOption.dalamKota,
      phoneNumber: '089765432671',
      paymentStatus: PaymentStatus.dp,
      paymentType: PaymentType.nonTunai,
      orderDetails: 'Nasi Goreng x2, Salad Buah x1');

    final cust2 = Customer(
      name: 'Bella',
      orderDate: '10-11-2025',
      deliveryDate: '12-11-2025',
      deliveryOption: DeliveryOption.luarKota,
      phoneNumber: '081234567890',
      paymentStatus: PaymentStatus.lunas,
      paymentType: PaymentType.tunai,
      orderDetails: 'Nasi Kuning x3, Tumis Sawi x2');

    orders.addAll([
      Order(
          customer: cust1,
          subtotal: 38000,
          deliveryFee: calculateShippingFee(cust1.deliveryOption)),
      Order(
          customer: cust2,
          subtotal: 66000,
          deliveryFee: calculateShippingFee(cust2.deliveryOption)),
    ]);
  }

  void addOrder(Order order) {
    orders.add(order);
  }

  num calculateShippingFee(DeliveryOption deliveryOption) {
    switch (deliveryOption) {
      case DeliveryOption.dalamKota:
        return 10000;
      case DeliveryOption.luarKota:
        return 20000;
    }
  }

  void showAllCustomers() {
    if (orders.isEmpty) {
      print('Belum ada pelanggan.');
      return;
    }

    print('=============================================');
    print('              Daftar Pelanggan               ');
    print('=============================================');
    for (var order in orders) {
      print('---------------------------------------------');
      print('Nama Pelanggan : ${order.customer.name}');
      print('Tanggal Pesan  : ${order.customer.orderDate}');
      print('Tanggal Kirim  : ${order.customer.deliveryDate}');
      print('Opsi Pengiriman: ${order.customer.deliveryOption.label}');
      print('No. Telepon    : ${order.customer.phoneNumber}');
      print('Status Bayar   : ${order.customer.paymentStatus.label}');
      print('Tipe Bayar     : ${order.customer.paymentType.label}');
      print('Detail Pesanan : ${order.customer.orderDetails}');
      print('Subtotal       : Rp ${order.subtotal}');
      print('Biaya Kirim    : Rp ${order.deliveryFee}');
      print('Total Bayar    : Rp ${order.totalPayment}');
    }
    print('---------------------------------------------');
  }

  void showMenuItems() {
    print('=============================================');
    print('               Daftar Menu Makanan          ');
    print('=============================================');

    for (var i = 0; i < foodMenuItems.length; i++) {
      print('${i+1}. ${foodMenuItems.keys.elementAt(i)} : Rp ${foodMenuItems.values.elementAt(i)}');
    }
  }

  void handleNewOrder() {
    stdout.write('Masukkan nama pelanggan: ');
    String name = stdin.readLineSync() ?? '';

    stdout.write('Masukkan tanggal pesan (dd-mm-yyyy): ');
    String orderDate = stdin.readLineSync() ?? '';

    stdout.write('Masukkan tanggal kirim (dd-mm-yyyy): ');
    String deliveryDate = stdin.readLineSync() ?? '';

    stdout.write('Masukkan opsi pengiriman (Dalam Kota / Luar Kota): ');
    String deliveryOption = stdin.readLineSync() ?? '';

    stdout.write('Masukkan no. telepon: ');
    String phoneNumber = stdin.readLineSync() ?? '';

    showMenuItems();
    stdout.write('Ingin memesan berapa jenis menu? ');
    int menuCount = int.parse(stdin.readLineSync() ?? '');

    String orderDetails = '';
    num subtotal = 0;
    num change = 0;
    
    DeliveryOption? deliveryOpt;
    final dOpt = deliveryOption.trim().toLowerCase();
    if (dOpt == 'dalam kota' || dOpt == 'dalamkota') {
      deliveryOpt = DeliveryOption.dalamKota;
    } else if (dOpt == 'luar kota' || dOpt == 'luarkota') {
      deliveryOpt = DeliveryOption.luarKota;
    } else {
      print('Opsi pengiriman tidak valid. Transaksi dibatalkan.');
      return;
    }

    num deliveryFee = calculateShippingFee(deliveryOpt);

    for (int i = 0; i < menuCount; i++) {
      stdout.write('Masukkan nomor menu ke-${i + 1}: ');
      int menuIndex = int.parse(stdin.readLineSync() ?? '') - 1;

      stdout.write('Masukkan jumlah porsi untuk ${foodMenuItems.keys.elementAt(menuIndex)}: ');
      int quantity = int.parse(stdin.readLineSync() ?? '');
  
      if (foodMenuItems.containsKey(foodMenuItems.keys.elementAt(menuIndex))) {
        num price = foodMenuItems[foodMenuItems.keys.elementAt(menuIndex)]!;
        subtotal += price * quantity;
        orderDetails += '${foodMenuItems.keys.elementAt(menuIndex)} x$quantity';
        if (i < menuCount - 1) {
          orderDetails += ', ';
        }
      } else {
        print('Menu ${foodMenuItems.keys.elementAt(menuIndex)} tidak tersedia.');
      }
    }

    print('Subtotal pesanan: Rp $subtotal');
    print('Biaya Kirim    : Rp $deliveryFee');
    print('Total Bayar    : Rp ${subtotal + deliveryFee}');
    stdout.write('Masukkan status pembayaran (Dp / Lunas): ');
    String paymentStatus = stdin.readLineSync() ?? '';

    stdout.write('Masukkan tipe pembayaran (Tunai / Non Tunai): ');
    String paymentType = stdin.readLineSync() ?? '';

    
    PaymentStatus? payStatus;
    final pStat = paymentStatus.trim().toLowerCase();
    if (pStat == 'dp') {
      payStatus = PaymentStatus.dp;
    } else if (pStat == 'lunas') {
      payStatus = PaymentStatus.lunas;
    } else {
      print('Status pembayaran tidak valid. Transaksi dibatalkan.');
      return;
    }

    PaymentType? payType;
    final pType = paymentType.trim().toLowerCase();
    final fullAmount = subtotal + deliveryFee;
    if (pType == 'tunai') {
      payType = PaymentType.tunai;
      stdout.write('Masukkan jumlah uang tunai: ');
      num cashAmount = num.parse(stdin.readLineSync() ?? '0');
      
      final payAmount = (payStatus == PaymentStatus.dp) ? (fullAmount * 0.5) : fullAmount;
      if (cashAmount < payAmount) {
        print('Uang tunai tidak cukup. Transaksi dibatalkan.');
        return;
      } else {
        if (payStatus == PaymentStatus.dp && cashAmount >= fullAmount) {
          payStatus = PaymentStatus.lunas;
        }
        change = cashAmount - payAmount;
        print('Kembalian: Rp $change');
      }
    } else if (pType == 'non tunai' || pType == 'nontunai') {
      payType = PaymentType.nonTunai;
      if (payStatus == PaymentStatus.dp) {
        print('DP non tunai dicatat (50% dibayar).');
      } else {
        print('Pembayaran non tunai diproses.');
      }
    } else {
      print('Tipe pembayaran tidak valid. Transaksi dibatalkan.');
      return;
    }

    final customer = Customer(
        name: name,
        orderDate: orderDate,
        deliveryDate: deliveryDate,
        deliveryOption: deliveryOpt,
        phoneNumber: phoneNumber,
        paymentStatus: payStatus,
        paymentType: payType,
        orderDetails: orderDetails);

    final order =
        Order(customer: customer, subtotal: subtotal, deliveryFee: deliveryFee);

    addOrder(order);

    print('\n================ STRUK SINGKAT ================');
    print('Nama Pelanggan : ${customer.name}');
    print('Tanggal Pesan  : ${customer.orderDate}');
    print('Tanggal Kirim  : ${customer.deliveryDate}');
    print('Opsi Pengiriman: ${customer.deliveryOption.label}');
    print('No. Telepon    : ${customer.phoneNumber}');
    print('Detail Pesanan : ${customer.orderDetails}');
    print('Subtotal       : Rp $subtotal');
    print('Biaya Kirim    : Rp $deliveryFee');
    print('Total Bayar    : Rp ${order.totalPayment}');
    print('Status Bayar   : ${customer.paymentStatus.label}');
    print('Tipe Bayar     : ${customer.paymentType.label}');
    print('Kembalian      : ${payType == PaymentType.tunai ? change : '-'}');
    print('=================================================');
  }

  void handleSettlement() {
    final dpOrders = orders.where((o) => o.customer.paymentStatus == PaymentStatus.dp).toList();
    if (dpOrders.isEmpty) {
      print('Tidak ada pesanan dengan status DP.');
      return;
    }

    print('Daftar Pesanan DP:');
    for (var i = 0; i < dpOrders.length; i++) {
      final o = dpOrders[i];
      print('${i + 1}. ${o.customer.name} | Tanggal: ${o.customer.orderDate} | Total: Rp ${o.fullAmount} | Terbayar: Rp ${o.totalPayment} | Sisa: Rp ${o.remaining()}');
    }

    stdout.write('Pilih nomor pesanan untuk pelunasan (0 untuk batal): ');
    int choice = int.parse(stdin.readLineSync() ?? '0');
    if (choice == 0) return;
    if (choice < 1 || choice > dpOrders.length) {
      print('Pilihan tidak valid.');
      return;
    }

    final order = dpOrders[choice - 1];
    final remaining = order.remaining();
    stdout.write('Jumlah pelunasan yang harus dibayar: Rp $remaining. Masukkan jumlah: ');
    num paid = num.parse(stdin.readLineSync() ?? '0');
    if (paid < remaining) {
      print('Jumlah pelunasan tidak cukup. Pelunasan dibatalkan.');
      return;
    }

    order.completePayment();
    final change = paid - remaining;
    print('Pelunasan berhasil. \nKembalian: Rp $change');
  }
}
