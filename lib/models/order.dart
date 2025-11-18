import 'package:catering_program/models/customer.dart';

class Order {
  Customer customer;
  num subtotal;
  num deliveryFee;
  
  late final num fullAmount;
  
  num totalPayment;

  Order({
    required this.customer,
    required this.subtotal,
    required this.deliveryFee,
  }) : totalPayment = 0 {
    fullAmount = subtotal + deliveryFee;
    if (customer.paymentStatus == PaymentStatus.dp) {
      totalPayment = fullAmount * 0.5;
    } else {
      totalPayment = fullAmount;
    }
  }

  num remaining() => fullAmount - totalPayment;

  void completePayment() {
    totalPayment = fullAmount;
    customer.paymentStatus = PaymentStatus.lunas;
  }
}