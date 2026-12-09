import 'package:flutter/material.dart';
import 'package:flutter_bath/bathingPage.dart';
import 'package:flutter_bath/bathinghistoryPage.dart';
import 'package:flutter_bath/setting.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 179, 219, 251),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text(
              "お風呂管理アプリ",
              style: TextStyle(
                fontSize: 40,
                fontWeight:FontWeight.bold,
                color: Color.fromARGB(255, 255, 255, 255),
              ),
            ),
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(
              // （2） 実際に表示するページ(ウィジェット)を指定する
              builder: (context) => Bathingpage()
            ));
              }, child: Text("入浴をはじめる"),
            ),
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(
              // （2） 実際に表示するページ(ウィジェット)を指定する
              builder: (context) => Bathinghistorypage()
            ));},
             child: Text("入浴履歴"),
            ),
             TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(
              builder: (context) => Setting()
            ));},
             child: Text("各種設定"),
            ),
          ],
        ),
      ),
    );
  }
}
