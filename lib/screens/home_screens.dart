import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Flashcard> flashcards = [
    Flashcard(
      question: "What is Flutter?",
      answer: "Flutter is a UI toolkit by Google.",
    ),
    Flashcard(
      question: "Who developed Dart?",
      answer: "Google",
    ),
  ];
  int currentIndex = 0;
  bool showAnswer = false;
void showAddDialog() {
  TextEditingController questionController = TextEditingController();
  TextEditingController answerController = TextEditingController();
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Add Flashcard"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: "Question",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(
                labelText: "Answer",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (questionController.text.isNotEmpty &&
                  answerController.text.isNotEmpty) {
                setState(() {
                  flashcards.add(
                    Flashcard(
                      question: questionController.text,
                      answer: answerController.text,
                    ),
                  );

                  currentIndex = flashcards.length - 1;
                  showAnswer = false;
                });

                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      );
    },
  );
}
void deleteFlashcard() {
  if (flashcards.isNotEmpty) {
    setState(() {
      flashcards.removeAt(currentIndex);

      if (currentIndex > 0) {
        currentIndex--;
      }

      showAnswer = false;
    });
  }
}
void showEditDialog() {
  TextEditingController questionController =
      TextEditingController(text: flashcards[currentIndex].question);

  TextEditingController answerController =
      TextEditingController(text: flashcards[currentIndex].answer);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Edit Flashcard"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: "Question",
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(
                labelText: "Answer",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                flashcards[currentIndex].question =
                    questionController.text;

                flashcards[currentIndex].answer =
                    answerController.text;
              });

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      );
    },
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color.fromARGB(255, 195, 196, 197),
      appBar: AppBar(
  title: const Text("Flashcard Quiz"),
  backgroundColor: Colors.indigo,
  foregroundColor: Colors.white,
  centerTitle: true,
),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (flashcards.isEmpty)
  const Center(
    child: Text(
      "No Flashcards Available",
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
  )
  else
        Card(
  elevation: 8,
  color: const Color(0xFF4F46E5),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),
  child: Padding(
    padding: const EdgeInsets.all(25),
    child: Column(
      children: [
        Text(
          flashcards[currentIndex].question,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 20),
        if (showAnswer)
          Text(
            flashcards[currentIndex].answer,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white70,
            ),
          ),
      ],
    ),
  ),
),
            const SizedBox(height: 20),
            ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.green,
    foregroundColor: Colors.white,
  ),
  onPressed: () {
                setState(() {
                  showAnswer = !showAnswer;
                });
              },
              child: const Text("Show Answer"),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                   onPressed: currentIndex > 0
                      ? () {
                          setState(() {
                            currentIndex--;
                            showAnswer = false;
                          });
                        }
                      : null,
                  child: const Text("Previous"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
),
                  onPressed: currentIndex < flashcards.length - 1
                      ? () {
                          setState(() {
                            currentIndex++;
                            showAnswer = false;
                          });
                        }
                      : null,
                  child: const Text("Next"),
                ),
              ],
            ),
             const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
  backgroundColor: Colors.red,
  foregroundColor: Colors.white,
),
              onPressed: deleteFlashcard,
              child: const Text("Delete"),
            ),
             const SizedBox(height: 10),
           ElevatedButton(
            style: ElevatedButton.styleFrom(
  backgroundColor: Colors.purple,
  foregroundColor: Colors.white,
),
                 onPressed: showEditDialog,
                 child: const Text("Edit"),
            ),
          ],
        ),
      ),
    floatingActionButton: FloatingActionButton(
  backgroundColor: Colors.indigo,
  foregroundColor: Colors.white,
  onPressed: showAddDialog,
  child: const Icon(Icons.add),
),
    );
  }
}