class PaymentService {
  void pay(double amount) {}
}

class CreditCardPayment extends PaymentService {
  @override
  void pay(double amount) {
    print("Paid $amount using Credit Card.");
  }
}

class PaypalPayment extends PaymentService {
  @override
  void pay(double amount) {
    print("Paid $amount using PayPal.");
  }
}

void main() {
  List<PaymentService> payments = [CreditCardPayment(), PaypalPayment()];

  for (var service in payments) {
    service.pay(100.0); // Same interface, different behavior
  }
}
