import 'dart:math';

typedef NumberPair = ({int num1, int num2});

class FirstscreenModel {
  FirstscreenModel({Random? random}) : _random = random ?? Random();

  static const totalRounds = 10;
  static const maxNumberExclusive = 100;

  final Random _random;

  NumberPair generateNumber() {
    final num1 = _random.nextInt(maxNumberExclusive);
    int num2;

    do {
      num2 = _random.nextInt(maxNumberExclusive);
    } while (num1 == num2);

    return (num1: num1, num2: num2);
  }

  bool isCorrectAnswer({
    required int selectedNumber,
    required NumberPair numbers,
  }) {
    final largerNumber = numbers.num1 > numbers.num2
        ? numbers.num1
        : numbers.num2;
    return selectedNumber == largerNumber;
  }
}
