import 'package:flutter/material.dart';
import 'game.dart';

void main() {
  runApp(const MainApp());
}

class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55,
      height: 55,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        color: switch (hitType) {
          HitType.hit => Colors.green,
          HitType.partial => Colors.yellow,
          HitType.miss => Colors.grey,
          _ => Colors.white,
        },
      ),
      child: Center(
        child: Text(
          letter.toUpperCase(),
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final Game game = Game();
  final TextEditingController controller = TextEditingController();

  String message = "";

  void submitGuess() {
    final input = controller.text.trim();

    try {
      setState(() {
        game.guess(input);
        controller.clear();

        if (game.didWin) {
          message = "🎉 You Win!";
        } else if (game.didLose) {
          message = "💀 You Lose! Word: ${game.hiddenWord}";
        } else {
          message = "";
        }
      });
    } catch (e) {
      setState(() {
        message = "❌ Invalid word";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text("Wordle Mini")),
        body: Column(
          children: [
            const SizedBox(height: 20),

            /// GRID
            buildGrid(),

            const SizedBox(height: 20),

            /// INPUT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: controller,
                maxLength: 5,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter 5-letter word",
                ),
              ),
            ),

            /// BUTTON
            ElevatedButton(
              onPressed: submitGuess,
              child: const Text("Guess"),
            ),

            const SizedBox(height: 10),

            /// MESSAGE
            Text(
              message,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildGrid() {
    return Column(
      children: List.generate(game.guesses.length, (row) {
        final word = game.guesses[row];

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (col) {
            final letter = word[col];
            return Tile(letter.char, letter.type);
          }),
        );
      }),
    );
  }
}