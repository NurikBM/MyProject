import 'package:flutter/material.dart';

// void main() {
//   String title = 'Coffee Break';
//   String name = 'Nurbek';
//   bool loyaltyCard = true;

//   Map<String, double> menu = {
//     'espresso': 800.0,
//     'americano': 1000.0,
//     'latte': 1200.5,
//   };

//   List<String> extras = ['caramel', 'almond milk', 'sugar free syrup'];
//   extras.add('cinnamon');
//   extras.remove('sugar free syrup');

//   List<String> order = ['latte', 'espresso', 'americano', 'milkshake'];
//   String paymentMethod = 'cash';
//   double cashGiven = 5000.0;

//   List<String> validOrder = [];
//   for (String item in order) {
//     if (menu.containsKey(item)) {
//       validOrder.add(item);
//     } else {
//       print('Drink "$item" not found (skipped)');
//     }
//   }

//   double total = calculateTotal(validOrder, menu, extras, loyaltyCard);

//   printReceipt(title, name, validOrder, menu, total, extras, loyaltyCard, paymentMethod, cashGiven);
// }

// double calculateCupPrice(double basePrice, List<String> extras) {
//   List<String> paidExtras = extras.where((item) => !item.contains('syrup')).toList();
//   return basePrice + (paidExtras.length * 150.0);
// }

// double calculateTotal(
//   List<String> validOrder,
//   Map<String, double> menu,
//   List<String> extras,
//   bool loyaltyCard,
// ) {
//   double total = 0.0;

//   for (int i = 0; i < validOrder.length; i++) {
//     double cupPrice = calculateCupPrice(menu[validOrder[i]]!, extras);

//     if (loyaltyCard && i % 2 == 1) {
//       cupPrice *= 0.8;
//     }

//     total += cupPrice;
//   }

//   return total;
// }

// String getPaymentInfo(String method, double total, double cashGiven) {
//   switch (method) {
//     case 'card':
//       return 'Card';
//     case 'qr':
//       return 'QR code';
//     case 'cash':
//       if (cashGiven >= total) {
//         return 'Cash (given: $cashGiven, change: ${cashGiven - total})';
//       } else {
//         return 'Cash (not enough money)';
//       }
//     default:
//       return 'Unknown';
//   }
// }

// void printReceiptExtras(List<String> extras) {
//   int i = 0;

//   while (i < extras.length) {
//     print('  + ${extras[i]}');
//     i++;
//   }
// }

// void printReceipt(
//   String title,
//   String name,
//   List<String> validOrder,
//   Map<String, double> menu,
//   double total,
//   List<String> extras,
//   bool loyaltyCard,
//   String paymentMethod,
//   double cashGiven,
// ) {
//   print('=== Receipt: $title ===');
//   print('Barista: $name');
//   print('Drinks:');

//   validOrder.forEach((drink) {
//     print('  - $drink (${calculateCupPrice(menu[drink]!, extras)} KZT)');
//   });

//   print('Extras:');
//   printReceiptExtras(extras);

//   print('Loyalty card: $loyaltyCard');
//   print('Total: $total');
//   print('Payment: ${getPaymentInfo(paymentMethod, total, cashGiven)}');
// }

// class Drink {
//   String name;
//   double price;

//   Drink(this.name, this.price);

//   String getDescription() {
//     return '$name — $price KZT';
//   }
// }

// class Coffee extends Drink {
//   Coffee(super.name, super.price);

//   @override
//   String getDescription() {
//     return 'Кофе: $name — $price KZT';
//   }
// }

// class Tea extends Drink {
//   Tea(super.name, super.price);

//   @override
//   String getDescription() {
//     return 'Чай: $name — $price KZT';
//   }
// }

// class Payment {
//   void pay(double amount) {
//     print('Оплата на сумму $amount KZT');
//   }
// }

// class CardPayment extends Payment {
//   @override
//   void pay(double amount) {
//     print('Оплата картой: $amount KZT');
//   }
// }

// class CashPayment extends Payment {
//   double cashGiven;

//   CashPayment(this.cashGiven);

//   @override
//   void pay(double amount) {
//     if (cashGiven >= amount) {
//       print('Оплата наличными: дано $cashGiven KZT, сдача ${cashGiven - amount} KZT');
//     } else {
//       print('Недостаточно наличных!');
//     }
//   }
// }

// class Order {
//   List<Drink> _drinks = [];
//   String? promoCode;

//   Order({this.promoCode});

//   void addDrink(Drink drink) {
//     _drinks.add(drink);
//   }

//   double getTotal() {
//     double total = 0;
//     for (Drink drink in _drinks) {
//       total += drink.price;
//     }

//     if (promoCode != null) {
//       total = total * 0.9;
//     }

//     return total;
//   }

//   void printReceipt(Payment payment) {
//     print('=== Чек ===');
//     for (Drink drink in _drinks) {
//       print(drink.getDescription());
//     }

//     if (promoCode != null) {
//       print('Промокод: $promoCode (скидка 10%)');
//     }

//     double total = getTotal();
//     print('Итого: $total KZT');
//     payment.pay(total);
//     print('===========\n');
//   }
// }

// void main() {
//   Order order1 = Order(promoCode: 'SALE10');
//   order1.addDrink(Coffee('Латте', 1200));
//   order1.addDrink(Tea('Зелёный чай', 800));

//   Payment cash = CashPayment(3000);
//   order1.printReceipt(cash);

//   Order order2 = Order();
//   order2.addDrink(Coffee('Эспрессо', 800));

//   Payment card = CardPayment();
//   order2.printReceipt(card);
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

class Drink {
  String name;
  double price;

  Drink(this.name, this.price);

  String getDescription() {
    return '$name — $price KZT';
  }
}

class Coffee extends Drink {
  Coffee(super.name, super.price);

  @override
  String getDescription() {
    return 'Кофе: $name — $price KZT';
  }
}

class Tea extends Drink {
  Tea(super.name, super.price);

  @override
  String getDescription() {
    return 'Чай: $name — $price KZT';
  }
}

final List<Drink> menuItems = [
  Coffee('Эспрессо', 800),
  Coffee('Американо', 1000),
  Coffee('Латте', 1200),
  Tea('Зелёный чай', 800),
];

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Coffee Break',
            style: TextStyle(color: Colors.white),
          ),
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 16),
            Icon(Icons.more_vert, color: Colors.white),
            SizedBox(width: 16),
          ],
          centerTitle: true,
        ),
        body: Center(
          child: ListView.separated(
            itemCount: menuItems.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(
                  menuItems[index].name,
                  style: const TextStyle(fontSize: 24),
                ),
                subtitle: Text(
                  '${menuItems[index].price} KZT',
                  style: const TextStyle(fontSize: 16),
                ),
                leading: CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 26, 71, 150),
                  child: Text(
                    menuItems[index].name[0],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                trailing: const Icon(
                  Icons.local_cafe,
                  color: Color.fromARGB(255, 26, 71, 150),
                ),
                onTap: () {
                  print(menuItems[index].getDescription());
                },
              );
            },
            separatorBuilder: (context, index) {
              return const Divider();
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print('Оформление заказа');
          },
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
          child: const Icon(Icons.shopping_cart, color: Colors.white),
        ),
      ),
    );
  }
}