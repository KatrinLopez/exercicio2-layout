import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejemplo Layout',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Exemplo de Layout"),
      ),

    floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.teal, 
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),

          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

            const SizedBox(height: 30),

            const Text(
              "Cabeçalho",
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Text(
                  "Texto 1",
                  style: TextStyle(fontSize: 40),
                ),
                Text(
                  "Texto 2",
                  style: TextStyle(fontSize: 40),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Container(
              width: 360,
              height: 150,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Conteúdo",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 50,
                ),
              ),
            ),

            const SizedBox(height: 30),

           ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 35),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                "ELEVATED BUTTON",
                style: TextStyle(fontSize: 27),
              ),
            )
          ],
        ),
      ),
    );
  }
}