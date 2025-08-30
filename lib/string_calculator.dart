class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final delimiterPattern = <String>[',', '\n'];
    String input = numbers;

    if (numbers.startsWith('//')) {
      final delimiterSection = numbers.substring(2, numbers.indexOf('\n'));
      input = numbers.substring(numbers.indexOf('\n') + 1);

      final regex = RegExp(r'\[(.*?)\]');
      final matches = regex.allMatches(delimiterSection);

      if (matches.isNotEmpty) {
        for (var match in matches) {
          delimiterPattern.add(RegExp.escape(match.group(1)!));
        }
      } else {
        delimiterPattern.add(RegExp.escape(delimiterSection));
      }
    }

    final tokens = input.split(RegExp(delimiterPattern.join('|')));

    final numbersList = tokens
        .where((t) => t.isNotEmpty)
        .map(int.parse)
        .where((n) => n <= 1000)
        .toList();

    final negatives = numbersList.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negatives not allowed: $negatives");
    }

    return numbersList.fold(0, (a, b) => a + b);
  }
}
