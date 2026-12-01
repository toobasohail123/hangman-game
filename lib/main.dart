
import 'package:flutter/material.dart';

void main() {
  runApp(const HangmanApp());
}

class HangmanApp extends StatelessWidget {
  const HangmanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hangman Game',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HangmanScreen(),
    );
  }
}

class HangmanScreen extends StatefulWidget {
  const HangmanScreen({super.key});

  @override
  State<HangmanScreen> createState() => _HangmanScreenState();
}

class _HangmanScreenState extends State<HangmanScreen> {
  final List<String> words = [
    'FLUTTER',
    'PYTHON',
    'COMPUTER',
    'MOBILE',
    'GITHUB',
  ];

  final List<String> stages = [
    '',
    '  O',
    '  O\n  |',
    '  O\n /|',
    '  O\n /|\\',
    '  O\n /|\\\n /',
    '  O\n /|\\\n / \\',
  ];

  int wordIndex = 0;
  int wrongGuesses = 0;
  Set<String> guessedLetters = {};

  String get word => words[wordIndex];

  bool get won => word.split('').every(
        (letter) => guessedLetters.contains(letter),
      );

  bool get lost => wrongGuesses >= 6;

  void guessLetter(String letter) {
    if (guessedLetters.contains(letter) || won || lost) return;

    setState(() {
      guessedLetters.add(letter);

      if (!word.contains(letter)) {
        wrongGuesses++;
      }
    });
  }

  void restartGame() {
    setState(() {
      wordIndex = (wordIndex + 1) % words.length;
      wrongGuesses = 0;
      guessedLetters.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0FF),
      appBar: AppBar(
        title: const Text(
          'HANGMAN GAME',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'Guess the Hidden Word!',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Wrong Attempts: $wrongGuesses / 6',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Container(
                width: 220,
                height: 180,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  stages[wrongGuesses],
                  style: const TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                children: word.split('').map((letter) {
                  return Container(
                    width: 35,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.deepPurple,
                          width: 3,
                        ),
                      ),
                    ),
                    child: Text(
                      guessedLetters.contains(letter) || lost
                          ? letter
                          : '_',
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              if (won || lost)
                Column(
                  children: [
                    Text(
                      won ? '🎉 YOU WON!' : '😢 GAME OVER!',
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    Text('Correct Word: $word'),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: restartGame,
                      child: const Text('Play Again'),
                    ),
                  ],
                )
              else
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 7,
                  runSpacing: 7,
                  children: 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
                      .split('')
                      .map((letter) {
                    final used = guessedLetters.contains(letter);

                    return SizedBox(
                      width: 42,
                      height: 42,
                      child: ElevatedButton(
                        onPressed:
                            used ? null : () => guessLetter(letter),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(
                          letter,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
