enum DeliveryOption { dalamKota, luarKota }

enum PaymentStatus { dp, lunas }

enum PaymentType { tunai, nonTunai }

class Customer {
  String name;
  String orderDate;
  String deliveryDate;
  DeliveryOption deliveryOption;
  String phoneNumber;
  PaymentStatus paymentStatus; 
  PaymentType paymentType; 
  String orderDetails;

  Customer({
    required this.name,
    required this.orderDate,
    required this.deliveryDate,
    required this.deliveryOption,
    required this.phoneNumber,
    required this.paymentStatus,
    required this.paymentType,
    required this.orderDetails,
  });

  @override
  String toString() {
    return 'Nama: $name\n'
        'Tanggal Pemesanan: $orderDate\n'
        'Tanggal Kirim: $deliveryDate\n'
        'Pilihan Kirim: ${deliveryOption.label}\n'
        'Nomor Telepon: $phoneNumber\n'
        'Status Bayar: ${paymentStatus.label}\n'
        'Jenis Pembayaran: ${paymentType.label}\n'
        'Pesanan: $orderDetails\n';
  }
}

extension DeliveryOptionLabel on DeliveryOption {
  String get label {
    switch (this) {
      case DeliveryOption.dalamKota:
        return 'Dalam Kota';
      case DeliveryOption.luarKota:
        return 'Luar Kota';
    }
  }
}

extension PaymentStatusLabel on PaymentStatus {
  String get label {
    switch (this) {
      case PaymentStatus.dp:
        return 'Dp';
      case PaymentStatus.lunas:
        return 'Lunas';
    }
  }
}

extension PaymentTypeLabel on PaymentType {
  String get label {
    switch (this) {
      case PaymentType.tunai:
        return 'Tunai';
      case PaymentType.nonTunai:
        return 'Non Tunai';
    }
  }
}