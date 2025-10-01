import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestion = 0;
  int _score = 0;

  final List<Map<String, Object>> _questions = [
    {
      "pregunta": "¿Cuál fue la primera consola de videojuegos?",
      "opciones": ["Atari 2600", "NES", "PlayStation", "Sega Genesis"],
      "respuesta": "Atari 2600",
    },
    {
      "pregunta": "¿Qué personaje es la mascota de Nintendo?",
      "opciones": ["Sonic", "Mario", "Pikachu", "Kirby"],
      "respuesta": "Mario",
    },
    {
      "pregunta": "¿Cuál es el videojuego más vendido de la historia?",
      "opciones": ["Tetris", "Minecraft", "GTA V", "Fortnite"],
      "respuesta": "Minecraft",
    },
  ];

  void _answerQuestion(String respuesta) {
    if (respuesta == _questions[_currentQuestion]["respuesta"]) {
      _score++;
    }
    setState(() {
      _currentQuestion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool finished = _currentQuestion >= _questions.length;

    return Scaffold(
      appBar: AppBar(title: const Text("Cuestionario")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: finished
            ? Center(
                child: Text(
                  "Juego terminado 🎉\nPuntaje: $_score/${_questions.length}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _questions[_currentQuestion]["pregunta"] as String,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...(_questions[_currentQuestion]["opciones"] as List<String>)
                      .map(
                        (opcion) => ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              194,
                              164,
                              247,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          onPressed: () => _answerQuestion(opcion),
                          child: Text(opcion),
                        ),
                      ),
                ],
              ),
      ),
    );
  }
}
