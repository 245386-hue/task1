import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aimen File Reader',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Aimen Nadeem - File App'),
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
  String fileContent = "Click a button to load data 👇";

  @override
  void initState() {
    super.initState();
    readTextFile('assets/simple.txt'); // default load
  }

  // 🔥 Updated function (dynamic file reading)
  Future<void> readTextFile(String path) async {
    try {
      String content = await rootBundle.loadString(path);
      setState(() {
        fileContent = content;
      });
    } catch (e) {
      setState(() {
        fileContent = "Error loading file ❌";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.pink[200],
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // 🎨 Styled Container
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.pink[100],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.purple, width: 2),
            ),
            child: Text(
              fileContent,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 20),

          // 🔘 Button 1
          ElevatedButton(
            onPressed: () {
              readTextFile('assets/simple.txt');
            },
            child: const Text("Show My Info"),
          ),

          const SizedBox(height: 10),

          // 🔘 Button 2
          ElevatedButton(
            onPressed: () {
              readTextFile('assets/info.txt');
            },
            child: const Text("Show Second File"),
          ),
        ],
      ),
    );
  }
}