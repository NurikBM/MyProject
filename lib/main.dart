import 'package:flutter/material.dart';

void main() {
  String title = 'Coffee Break';
  String name = 'Nurbek';
  bool loyaltyCard = true;

  Map<String, double> menu = {
    'espresso': 800.0,
    'americano': 1000.0,
    'latte': 1200.5,
  };

  List<String> extras = ['caramel', 'almond milk', 'sugar free syrup'];
  extras.add('cinnamon');
  extras.remove('sugar free syrup');

  List<String> order = ['latte', 'espresso', 'americano', 'milkshake'];
  String paymentMethod = 'cash';
  double cashGiven = 5000.0;

  List<String> validOrder = [];
  for (String item in order) {
    if (menu.containsKey(item)) {
      validOrder.add(item);
    } else {
      print('Drink "$item" not found (skipped)');
    }
  }

  double total = calculateTotal(validOrder, menu, extras, loyaltyCard);

  printReceipt(title, name, validOrder, menu, total, extras, loyaltyCard, paymentMethod, cashGiven);
}

double calculateCupPrice(double basePrice, List<String> extras) {
  List<String> paidExtras = extras.where((item) => !item.contains('syrup')).toList();
  return basePrice + (paidExtras.length * 150.0);
}

double calculateTotal(
  List<String> validOrder,
  Map<String, double> menu,
  List<String> extras,
  bool loyaltyCard,
) {
  double total = 0.0;

  for (int i = 0; i < validOrder.length; i++) {
    double cupPrice = calculateCupPrice(menu[validOrder[i]]!, extras);

    if (loyaltyCard && i % 2 == 1) {
      cupPrice *= 0.8;
    }

    total += cupPrice;
  }

  return total;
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

void printReceiptExtras(List<String> extras) {
  int i = 0;

  while (i < extras.length) {
    print('  + ${extras[i]}');
    i++;
  }
}

void printReceipt(
  String title,
  String name,
  List<String> validOrder,
  Map<String, double> menu,
  double total,
  List<String> extras,
  bool loyaltyCard,
  String paymentMethod,
  double cashGiven,
) {
  print('=== Receipt: $title ===');
  print('Barista: $name');
  print('Drinks:');

  validOrder.forEach((drink) {
    print('  - $drink (${calculateCupPrice(menu[drink]!, extras)} KZT)');
  });

  print('Extras:');
  printReceiptExtras(extras);

  print('Loyalty card: $loyaltyCard');
  print('Total: $total');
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