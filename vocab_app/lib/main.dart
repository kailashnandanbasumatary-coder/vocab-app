import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(VocabularyApp());
}

class VocabularyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vocabulary Builder',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF1E1E2C),
      ),
      home: VocabularyScreen(),
    );
  }
}

class VocabularyScreen extends StatefulWidget {
  @override
  _VocabularyScreenState createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  final List<Map<String, String>> words = [
    {
      'word': 'Eloquent',
      'meaning': 'Fluent or persuasive in speaking or writing',
      'example': 'She gave an eloquent speech on education.'
    },
    {
      'word': 'Diligent',
      'meaning': 'Showing care and effort in work or duties',
      'example': 'He is a diligent student who studies daily.'
    },
    {
      'word': 'Serene',
      'meaning': 'Calm, peaceful, and untroubled',
      'example': 'The lake looked serene in the morning light.'
    },
    {
      'word': 'Empathy',
      'meaning': 'The ability to understand and share others’ feelings',
      'example': 'Teachers should have empathy for their students.'
    },
    {
      'word': 'Resilient',
      'meaning': 'Able to recover quickly from difficulties',
      'example': 'Children are often resilient after challenges.'
    },
  ];

  int currentIndex = 0;

  void _showNextWord() {
    setState(() {
      currentIndex = Random().nextInt(words.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    final word = words[currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Vocabulary"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          color: Colors.deepPurple[400],
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  word['word']!,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Meaning: ${word['meaning']}",
                  style: const TextStyle(fontSize: 18, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  "Example: ${word['example']}",
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _showNextWord,
                  child: const Text("Next Word"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
