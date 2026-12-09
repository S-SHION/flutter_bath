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
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("お風呂管理アプリ"),
        actions: [
          Icon(Icons.add),
          Icon(Icons.share),
        ]
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text("お風呂管理アプリ"),
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(
              builder: (context) => Bathingpage()
            ));
              }, 
              child: Text("入浴スタート"),
            ),
            TextButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(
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
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
