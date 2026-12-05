import 'package:flutter/material.dart';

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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(
                'assets/563-536x354.jpg',
                width: 300,
                height: 300,
                fit: BoxFit.cover,
              ),
              // обычный текст с настройкой стиля
              Text(
                'Hello, SmartCastle!',
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: 'Roboto',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 16, 75, 178),
                  decoration: TextDecoration.underline,
                ),
                textAlign: TextAlign.center,
              ),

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
              ElevatedButton(
                child: Text("Сохранить"),
                // onPressed: null,
                onPressed: () {
                  print("Elevated Button Pressed");
                },
              ),

              // текстовая кнопка
              TextButton(
                child: Text("Отменить"),
                // onPressed: null,
                onPressed: () {
                  print("Text Button Pressed");
                },
              ),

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
          ),
        ),
      ),
    );
  }
}
