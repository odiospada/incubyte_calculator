# test_incubyte_calculator_tdd

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

notes for all Step

step 1 & 2 :

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    return numbers
        .split(',')
        .map((e) => int.parse(e))
        .fold(0, (a, b) => a + b);

}
}

step 3 :

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    var parts = numbers.split(RegExp('[,\n]'));

    final parseNumbers = parts.map((e) => int.parse(e));

    return parseNumbers.fold(0, (sum, n) => sum + n);

}
}

step 4 :

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    String delimiterPattern = '[,\n]';
    String input = numbers;

    // check custom delimiter format: //;\n1;2
    if (numbers.startsWith("//")) {
      final delimiterEndIndex = numbers.indexOf("\n");
      final delimiter = numbers.substring(2, delimiterEndIndex);
      delimiterPattern = '[$delimiter\n,]';
      input = numbers.substring(delimiterEndIndex + 1);
    }

    final parts =
        input.split(RegExp(delimiterPattern)).where((e) => e.isNotEmpty);
    final parsedNumbers = parts.map(int.parse).toList();

    return parsedNumbers.fold(0, (sum, n) => sum + n);

}
}

step 5 :

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    String delimiterPattern = '[,\n]';
    String input = numbers;

    // check custom delimiter format: //;\n1;2
    if (numbers.startsWith("//")) {
      final delimiterEndIndex = numbers.indexOf("\n");
      final delimiter = numbers.substring(2, delimiterEndIndex);
      delimiterPattern = '[$delimiter\n,]';
      input = numbers.substring(delimiterEndIndex + 1);
    }

    final parts =
        input.split(RegExp(delimiterPattern)).where((e) => e.isNotEmpty);
    final parsedNumbers = parts.map(int.parse).toList();

    final negatives = parsedNumbers.where((e) => e < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negatives not allowed: ${negatives.join(', ')}");
    }

    return parsedNumbers.fold(0, (sum, n) => sum + n);

}
}

step 6

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    String delimiterPattern = '[,\n]';
    String input = numbers;

    // check custom delimiter format: //;\n1;2
    if (numbers.startsWith("//")) {
      final delimiterEndIndex = numbers.indexOf("\n");
      final delimiter = numbers.substring(2, delimiterEndIndex);
      delimiterPattern = '[$delimiter\n,]';
      input = numbers.substring(delimiterEndIndex + 1);
    }

    final parts =
        input.split(RegExp(delimiterPattern)).where((e) => e.isNotEmpty);
    final parsedNumbers = parts.map(int.parse).toList();

    final negatives = parsedNumbers.where((e) => e < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negatives not allowed: ${negatives.join(', ')}");
    }

    final filteredNumber = parsedNumbers.where((e) => e <= 1000);

    return filteredNumber.fold(0, (sum, n) => sum + n);

}
}

step 7

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    String input = numbers;
    List<String> delimiters = [',', '\n'];

    // Cek apakah ada custom delimiter
    if (numbers.startsWith("//")) {
      final delimiterEndIndex = numbers.indexOf("\n");
      final delimiterSection = numbers.substring(2, delimiterEndIndex);

      final regex = RegExp(r"\[(.+?)\]");
      final match = regex.firstMatch(delimiterSection);
      if (match != null) {
        delimiters.add(match.group(1)!);
      } else {
        delimiters.add(delimiterSection);
      }

      input = numbers.substring(delimiterEndIndex + 1);
    }


    final delimiterPattern = RegExp(delimiters.map(RegExp.escape).join("|"));

    final parts = input.split(delimiterPattern).where((e) => e.isNotEmpty);
    final parsedNumbers = parts.map(int.parse).toList();

    final negatives = parsedNumbers.where((e) => e < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negatives not allowed: ${negatives.join(', ')}");
    }

    final filteredNumber = parsedNumbers.where((e) => e <= 1000);

    return filteredNumber.fold(0, (sum, n) => sum + n);

}
}

step 8

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    String input = numbers;
    final delimiters = <String>[',', '\n'];

    if (numbers.startsWith("//")) {
      final delimiterEndIndex = numbers.indexOf("\n");
      final delimiterSection = numbers.substring(2, delimiterEndIndex);

      final regex = RegExp(r"\[(.+?)\]");
      final matches = regex.allMatches(delimiterSection);
      if (matches.isNotEmpty) {
        for (var match in matches) {
          delimiters.add(RegExp.escape(match.group(1)!));
        }
      } else {
        delimiters.add(delimiterSection);
      }

      input = numbers.substring(delimiterEndIndex + 1);
    }

    final tokens = input.split(RegExp(delimiters.join('|')));

    final numbersList = tokens
        .where((t) => t.isNotEmpty)
        .map(int.parse)
        .where((n) => n <= 1000);

    final negatives = numbersList.where((e) => e < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negatives not allowed: ${negatives.join(', ')}");
    }

    final filteredNumber = numbersList.where((e) => e <= 1000);

    return filteredNumber.fold(0, (sum, n) => sum + n);

}
}

step 9 :

class StringCalculator {
int add(String numbers) {
if (numbers.isEmpty) return 0;

    final delimiterPattern = <String>[',', '\n'];
    String input = numbers;

    // Cek custom delimiter
    if (numbers.startsWith('//')) {
      final delimiterSection = numbers.substring(2, numbers.indexOf('\n'));
      input = numbers.substring(numbers.indexOf('\n') + 1);

      // Regex cari semua delimiter dalam []
      final regex = RegExp(r'\[(.*?)\]');
      final matches = regex.allMatches(delimiterSection);

      if (matches.isNotEmpty) {
        for (var match in matches) {
          delimiterPattern.add(RegExp.escape(match.group(1)!));
        }
      } else {
        // Hanya single char delimiter
        delimiterPattern.add(RegExp.escape(delimiterSection));
      }
    }

    // Split pakai semua delimiter
    final tokens = input.split(RegExp(delimiterPattern.join('|')));

    final numbersList = tokens
        .where((t) => t.isNotEmpty)
        .map(int.parse)
        .where((n) => n <= 1000)
        .toList();

    // Handle negative numbers
    final negatives = numbersList.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception("negatives not allowed: $negatives");
    }

    return numbersList.fold(0, (a, b) => a + b);

}
}
