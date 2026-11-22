import 'package:flutter/material.dart';

void main() {
  String title = 'Coffee Break';
  String name = 'Nurbek';
  int number = 2;
  bool loyaltyCard = true;

  Map<String, double> menu = {
    'espresso': 800.0,
    'americano': 1000.0,
    'latte': 1200.5,
  };

  List<String> extras = ['caramel', 'almond milk', 'sugar free syrup'];
  extras.add('cinnamon');
  extras.remove('sugar free syrup');

  String drink = 'latte';
  String paymentMethod = 'cash';
  double cashGiven = 5000.0;

  if (!menu.containsKey(drink)) {
    print('Drink not found');
    return;
  }

  double cupPrice = calculateCupPrice(menu[drink]!, extras);
  double total = calculateTotal(cupPrice, number);

  printReceipt(title, name, drink, number, cupPrice, total, extras, loyaltyCard, paymentMethod, cashGiven);
}

double calculateCupPrice(double basePrice, List<String> extras) {
  return basePrice + (extras.length * 150.0);
}

double calculateTotal(double cupPrice, int number) {
  return cupPrice * number;
}

String getPaymentInfo(String method, double total, double cashGiven) {
  switch (method) {
    case 'card':
      return 'Card';
    case 'qr':
      return 'QR code';
    case 'cash':
      if (cashGiven >= total) {
        return 'Cash (given: $cashGiven, change: ${cashGiven - total})';
      } else {
        return 'Cash (not enough money)';
      }
    default:
      return 'Unknown';
  }
}

void printReceipt(
  String title,
  String name,
  String drink,
  int number,
  double cupPrice,
  double total,
  List<String> extras,
  bool loyaltyCard,
  String paymentMethod,
  double cashGiven,
) {
  print('=== Receipt: $title ===');
  print('Barista: $name');
  print('Drink: $drink');
  print('Price: $number x $cupPrice - $total');
  print('Extras: ${extras.join(', ')}');
  print('Loyalty card: $loyaltyCard');
  print('Payment: ${getPaymentInfo(paymentMethod, total, cashGiven)}');
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
