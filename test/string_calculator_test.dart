import 'package:flutter_test/flutter_test.dart';
import 'package:test_incubyte_calculator_tdd/string_calculator.dart';

void main() {
  group("String Calculator .add", () {
    test("Should return 0 for input empty string(" ")", () {
      final stringCalculator = StringCalculator();
      expect(stringCalculator.add(""), 0);
    });

    test("Should return number itself if single number", () {
      final stringCalculator = StringCalculator();
      expect(stringCalculator.add("1"), 1);
    });

    test("Should return sum of two comma separated numbers", () {
      final stringCalculator = StringCalculator();
      expect(stringCalculator.add("1,5"), 6);
    });

    test("should return sum of multiple numbers", () {
      final stringCalculator = StringCalculator();
      expect(stringCalculator.add("1,2,3,4,5,6,7"), 28);
    });

    test("Should return sum of two comma and \n separated numbers", () {
      final stringCalculator = StringCalculator();
      expect(stringCalculator.add("1\n2,3"), 6);
    });

    test('should support custom delimiter like //;\n1;2', () {
      final calculator = StringCalculator();
      expect(calculator.add("//;\n1;2"), 3);
    });

    test(
        "should support custom delimiter like //-\n1-2,3\n4 and use it together with , and \n ",
        () {
      final stringCalculator = StringCalculator();
      expect(stringCalculator.add("//-\n1-2,3\n4"), 10);
    });

    test('should throw exception when negative numbers are present', () {
      final calculator = StringCalculator();
      expect(
          () => calculator.add("1,-2,3,-4"),
          throwsA(predicate(
              (e) => e.toString().contains("negatives not allowed"))));
    });
    test(
        'should throw exception when negative numbers are present and using custom delimeter except character -',
        () {
      final calculator = StringCalculator();
      expect(
          () => calculator.add("//;\n1;-2;-3;-4"),
          throwsA(predicate(
              (e) => e.toString().contains("negatives not allowed"))));
    });

    test('should ignore numbers bigger than 1000', () {
      final calculator = StringCalculator();
      expect(calculator.add("2,1001"), 2);
    });

    test(
        'Delimiters can be of any length with the following format: “//[delimiter]\n',
        () {
      final calculator = StringCalculator();
      expect(calculator.add("//[***]\n1***2***3"), 6);
    });

    test('should support multiple custom delimiters', () {
      final calculator = StringCalculator();
      expect(calculator.add("//[*][%]\n1*2%3"), 6);
    });

    test('should support multiple delimiters with length > 1', () {
      final calculator = StringCalculator();
      expect(calculator.add("//[***][%%]\n1***2%%3"), 6);
    });
  });
}
