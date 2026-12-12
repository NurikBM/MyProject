import 'package:flutter/material.dart';

const List<String> items = [
  'Jensen Huang',
  'Elon Musk',
  'Warren Buffett',
  'Item 4',
  'Item 5',
  'Item 6',
  'Item 7',
  'Item 8',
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
            'SmartCastle',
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
          // elevation: 4.0,
        ),
        // body: Center(
        body: Center(
          /* child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.star),
              SizedBox(height: 20),
              Text(
                "Stars",
                // style: TextStyle(fontSize: 24, backgroundColor: Colors.yellow),
              ),
              SizedBox(height: 20),
              Icon(Icons.stars),
              SizedBox(height: 20),
              SizedBox(
                height: 35,
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text("SizedBox Button"),
                ),
              ),

              // Spacer(),
              Padding(
                // padding: const EdgeInsets.all(16.0),
                // padding: const EdgeInsets.symmetric(vertical: 35.0),
                padding: const EdgeInsets.only(
                  top: 16.0,
                  // bottom: 16.0,
                  // left: 16.0,
                  // right: 16.0,
                ),
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text("Padding Button"),
                ),
              ),

              // Spacer(),
              // Expanded(
              //   child: ElevatedButton(
              //     onPressed: () {},
              //     child: Text(
              //       "Expanded Button long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text long text",
              //     ),
              //   ),
              // ),
              Container(
                padding: const EdgeInsets.all(16.0),
                // color: Colors.blue,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: Colors.black, width: 3.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.5),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3), // changes position of shadow
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text("Container Text"),
                ),
              ),

              // Spacer(),
              Stack(
                children: [
                  Image.asset(
                    'assets/563-536x354.jpg',
                    width: 300,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.75),
                      padding: const EdgeInsets.all(8.0),
                      child: const Text(
                        'Discount -50%',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      // color: Colors.black.withValues(alpha: 0.75),
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(28.0),
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
              Image.asset(
                'assets/563-536x354.jpg',
                width: 300,
                height: 300,
                fit: BoxFit.cover,
              ),
              // обычный текст с настройкой стиля
              // Text(
              // 'Hello, SmartCastle!',
              // style: TextStyle(
              // fontSize: 24,
              // fontFamily: 'Roboto',
              // fontStyle: FontStyle.italic,
              // fontWeight: FontWeight.w400,
              // color: Color.fromARGB(255, 16, 75, 178),
              // decoration: TextDecoration.underline,
              // ),
              // textAlign: TextAlign.center,
              // ),

              // иконка из библиотеки Material Icons
              // child: Icon(
              //   Icons.home,
              //   size: 250,
              //   color: Color.fromARGB(255, 58, 97, 166),
              // ),

              // изображение из сети
              // child: Image(
              //   image: NetworkImage('https://picsum.photos/200/300'),
              //   width: 300,
              //   height: 300,
              //   fit: BoxFit.cover,
              // ),
              // child: Image.network(
              //   'https://picsum.photos/200/300',
              //   width: 300,
              //   height: 300,
              //   fit: BoxFit.cover,
              // ),
              // child:

              // кнопка
              // ElevatedButton(
              // child: Text("Сохранить"),
              // // onPressed: null,
              // onPressed: () {
              // print("Elevated Button Pressed");
              // },
              // ),

              // текстовая кнопка
              // TextButton(
              // child: Text("Отменить"),
              // // onPressed: null,
              // onPressed: () {
              // print("Text Button Pressed");
              // },
              // ),

              // иконка кнопка
              // child: IconButton(
              //   icon: Icon(Icons.save),
              //   iconSize: 50,
              //   color: Color.fromARGB(255, 58, 97, 166),
              //   onPressed: null,
              //   // onPressed: () {
              //   //   print("Сохранено");
              //   // },
              // ),
            ],
          ),*/

          // создание списка виджетов из list с помощью ListView
          // child: ListView(
          //   children: [
          //     Container(
          //       padding: const EdgeInsets.all(16.0),
          //       height: 300,
          //       color: Colors.red,
          //     ),
          //     Container(
          //       padding: const EdgeInsets.all(16.0),
          //       height: 300,
          //       color: Colors.green,
          //     ),
          //     Container(
          //       padding: const EdgeInsets.all(16.0),
          //       height: 300,
          //       color: Colors.blue,
          //     ),
          //   ],
          // ),

          // создание списка виджетов из list с помощью ListView.builder
          // child: ListView.builder(
          //   itemCount: items.length,
          //   itemBuilder: (context, index) {
          //     return Text(items[index], style: TextStyle(fontSize: 24));
          //   },
          // ),
          child: ListView.separated(
            itemCount: items.length,
            itemBuilder: (context, index) {
              // return Text(items[index], style: TextStyle(fontSize: 24));
              return ListTile(
                title: Text(items[index], style: TextStyle(fontSize: 24)),
                subtitle: Text(
                  '+7 999 999 99 99',
                  style: TextStyle(fontSize: 16),
                ),
                leading: CircleAvatar(
                  backgroundColor: Color.fromARGB(255, 26, 71, 150),
                  child: Text(
                    items[index][0], // First letter of the item
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                // leading: Icon(Icons.person),
                trailing: Icon(
                  Icons.phone,
                  color: Color.fromARGB(255, 26, 71, 150),
                ),
                onTap: () {
                  // print('Tapped on ${items[index]}');
                },
              );
            },
            separatorBuilder: (context, index) {
              return Divider();
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // print("Floating Action Button Pressed");
          },
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
          child: Icon(Icons.phone, color: Colors.white),
        ),
      ),
    );
  }
}
