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
      title: 'Dart Programming Basics',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController firstController =
  TextEditingController();

  final TextEditingController secondController =
  TextEditingController();

  String result = '';

  // Required palindrome function
  bool isPalindrome(String text) {
    String reversed = text.split('').reversed.join('');
    return text == reversed;
  }

  // Required add function
  int add(int a, int b) {
    return a + b;
  }

  // Check Age
  void checkAge() {
    try {
      int age = int.parse(firstController.text.trim());

      setState(() {
        if (age >= 18) {
          result = 'Adult';
        } else if (age >= 13) {
          result = 'Teenager';
        } else {
          result = 'Child';
        }
      });
    } catch (e) {
      setState(() {
        result = 'Invalid input';
      });
    }
  }

  // Palindrome Check
  void checkPalindrome() {
    String text = firstController.text.trim();

    if (text.isEmpty) {
      setState(() {
        result = 'Invalid input';
      });
      return;
    }

    bool answer = isPalindrome(text);

    setState(() {
      result = 'Palindrome: $answer';
    });
  }

  // Add Numbers
  void addNumbers() {
    try {
      int firstNumber = int.parse(firstController.text.trim());
      int secondNumber = int.parse(secondController.text.trim());

      int sum = add(firstNumber, secondNumber);

      setState(() {
        result = 'Sum: $sum';
      });
    } catch (e) {
      setState(() {
        result = 'Invalid input';
      });
    }
  }

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dart Programming Basics'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: firstController,
              decoration: const InputDecoration(
                labelText: 'First Input',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: secondController,
              decoration: const InputDecoration(
                labelText: 'Second Input',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: checkAge,
              child: const Text('Check Age'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: checkPalindrome,
              child: const Text('Palindrome Check'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addNumbers,
              child: const Text('Add Numbers'),
            ),

            const SizedBox(height: 30),

            Text(
              result,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}