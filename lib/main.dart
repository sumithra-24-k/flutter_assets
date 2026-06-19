import 'dart:convert';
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
      title: 'Flutter Assets and Files',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Screen1())),
              child: const Text('Screen 1 (Full Image)'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Screen2())),
              child: const Text('Screen 2 (ListView Images)'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CustomFontPage())),
              child: const Text('Custom Font'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LocalFilesPage())),
              child: const Text('Read JSON & Text'),
            ),
          ],
        ),
      ),
    );
  }
}

//EXERCISE 1: Screen 1 only show one image
class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen 1: Full Image')),
      body: SizedBox.expand(
        child: Image.asset('assets/images/sample1.jpg', fit: BoxFit.cover),
      ),
    );
  }
}

//EXERCISE 1: SCREEN 2 
class Screen2 extends StatelessWidget {
  final List<String> images = [
    'assets/images/sample1.jpg',
    'assets/images/sample2.jpg',
    'assets/images/sample3.jpg'
  ];

  Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen 2: Image ListView')),
      body: ListView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: Image.asset(images[index], height: 200, fit: BoxFit.cover),
          );
        },
      ),
    );
  }
}

//EXERCISE 2: CUSTOM FONT
class CustomFontPage extends StatelessWidget {
  const CustomFontPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Font')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Regular Custom Font',
              style: TextStyle(fontFamily: 'CustomFont', fontSize: 24),
            ),
            SizedBox(height: 20),
            Text(
              'Bold Custom Font',
              style: TextStyle(fontFamily: 'CustomFont', fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

//EXERCISE 3: READ JSON & TEXT FILES
class LocalFilesPage extends StatefulWidget {
  const LocalFilesPage({super.key});

  @override
  State<LocalFilesPage> createState() => _LocalFilesPageState();
}

class _LocalFilesPageState extends State<LocalFilesPage> {
  String textData = 'Loading Text...';
  String jsonData = 'Loading JSON...';

  @override
  void initState() {
    super.initState();
    loadFiles();
  }

  Future<void> loadFiles() async {
    final tContent = await rootBundle.loadString('assets/data/sample.txt');
    final jContent = await rootBundle.loadString('assets/data/sample.json');
    final Map<String, dynamic> parsedJson = jsonDecode(jContent);

    setState(() {
      textData = tContent;
      jsonData = parsedJson['message'] ?? 'No key found';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Read JSON & Text')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Text File Content:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text(textData, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            const Text('JSON File (Parsed Message):', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text(jsonData, style: const TextStyle(fontSize: 16, color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}