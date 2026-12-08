import 'package:material_ui/material_ui.dart';
import 'package:number_game/models/firstscreen_model.dart';

class FirstscreenView extends StatefulWidget {
  const FirstscreenView({super.key});

  @override
  State<FirstscreenView> createState() => _FirstscreenViewState();
}

class _FirstscreenViewState extends State<FirstscreenView> {
  final _model = FirstscreenModel();
  late NumberPair numbers;
  int incorrectScore = 0;
  int correctScore = 0;
  String resultMessage = 'Pick the larger number';

  int get _roundsPlayed => correctScore + incorrectScore;

  bool get _isGameOver => _roundsPlayed >= FirstscreenModel.totalRounds;

  String get _gameOutcome =>
      correctScore > incorrectScore ? 'You win!' : 'You lose!';

  Color get _feedbackColor => switch (resultMessage) {
    'Correct!' || 'You win!' => Colors.green.shade700,
    'Wrong!' || 'You lose!' => Colors.red.shade700,
    _ => Colors.black87,
  };

  @override
  void initState() {
    super.initState();
    numbers = _model.generateNumber();
  }

  void _handleAnswer(int selectedNumber) {
    if (_isGameOver) return;

    final isCorrect = _model.isCorrectAnswer(
      selectedNumber: selectedNumber,
      numbers: numbers,
    );

    setState(() {
      if (isCorrect) {
        correctScore++;
      } else {
        incorrectScore++;
      }

      resultMessage = _isGameOver
          ? _gameOutcome
          : isCorrect
          ? 'Correct!'
          : 'Wrong!';

      if (!_isGameOver) {
        numbers = _model.generateNumber();
      }
    });
  }

  void _restart() {
    setState(() {
      incorrectScore = 0;
      correctScore = 0;
      resultMessage = 'Pick the larger number';
      numbers = _model.generateNumber();
    });
  }

  Widget _numberButton(int number) {
    return SizedBox(
      height: 112,
      child: OutlinedButton(
        onPressed: _isGameOver ? null : () => _handleAnswer(number),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.black87,
          side: const BorderSide(color: Colors.black54, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '$number',
            style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black54, width: 1.5),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text(
                  'Number Generator',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                Row(
                  children: [
                    Expanded(child: _numberButton(numbers.num1)),
                    const SizedBox(width: 18),
                    Expanded(child: _numberButton(numbers.num2)),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      'Result',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      resultMessage,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _feedbackColor,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'Correct:  $correctScore',
                      style: const TextStyle(fontSize: 21),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Incorrect:  $incorrectScore',
                      style: const TextStyle(fontSize: 21),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      _isGameOver
                          ? _gameOutcome
                          : 'Round: $_roundsPlayed / ${FirstscreenModel.totalRounds}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                TextButton(onPressed: _restart, child: const Text('Restart')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
