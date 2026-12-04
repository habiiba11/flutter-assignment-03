import 'dart:io';

void requireValues(List<num> values) {
  if (values.isEmpty) throw ArgumentError('List must not be empty');
}

num getMin(List<num> values) {
  requireValues(values);
  var result = values.first;
  for (final n in values.skip(1)) {
    if (n < result) result = n;
  }
  return result;
}

num getSecondSmallest(List<num> values) {

  requireValues(values);
  num? first, second;
  for (final n in values) {
    if (first == null || n < first) {
      second = first;
      first = n;
    } else if (n != first && (second == null || n < second)) {
      second = n;
    }
  }
  if (second == null) throw ArgumentError('Need two distinct numbers');
  return second;
}

bool hasValue(List<num> values, num target) {
  for (final n in values) {
    if (n == target) return true;
  }
  return false;
}

void containsValue(List<num> values, num target) {
  print(hasValue(values, target) ? 'Yes' : 'No');
}

int CalculateEven(List<int> values) {
  var total = 0;
  for (final n in values) {
    if (n % 2 == 0) total += n;
  }
  return total;
}

List<String> gradesFor(List<num> scores) {
  requireValues(scores);
  var best = scores.first;
  for (final s in scores) {
    if (s > best) best = s;
  }
  final grades = <String>[];
  for (final s in scores) {
    if (s >= best - 10) {
      grades.add('A');
    } else if (s >= best - 20) {
      grades.add('B');
    } else if (s >= best - 30) {
      grades.add('C');
    } else if (s >= best - 40) {
      grades.add('D');
    } else {
      grades.add('F');
    }
  }
  return grades;
}

void assignGrades(List<num> scores) {
  final grades = gradesFor(scores);
  for (var i = 0; i < scores.length; i++) {
    print('Student ${i + 1}: score ${scores[i]}, grade ${grades[i]}');
  }
}

({double average, int aboveOrEqual, int below}) scoreAnalysis(
  List<num> scores,
) {
  requireValues(scores);
  num total = 0;
  for (final s in scores) {
    total += s;
  }
  final average = total / scores.length;
  var aboveOrEqual = 0, below = 0;
  for (final s in scores) {
    if (s >= average) {
      aboveOrEqual++;
    } else {
      below++;
    }
  }
  return (average: average, aboveOrEqual: aboveOrEqual, below: below);
}

void analyzeScores(List<num> scores) {
  final r = scoreAnalysis(scores);
  print(
    'Average: ${r.average}\nAbove or equal: ${r.aboveOrEqual}\nBelow: ${r.below}',
  );
}

List<int> reversedCopy(List<int> values) {
  final result = <int>[];
  for (var i = values.length - 1; i >= 0; i--) {
    result.add(values[i]);
  }
  return result;
}

void reverseArray(List<int> values) => print(reversedCopy(values).join(' '));
List<num> distinctNumbers(List<num> values) {

  final seen = <num>{}, result = <num>[];
  for (final n in values) {
    if (seen.add(n)) result.add(n);
  }
  return result;
}

void getDistinctNumbers(List<num> values) {
  final result = distinctNumbers(values);
  print('Distinct count: ${result.length}');
  print(result.join(' '));
}

Map<num, int> countsFor(List<num> values) {
  final counts = <num, int>{};
  for (final n in values) {
    counts[n] = (counts[n] ?? 0) + 1;
  }
  return counts;
}

void CountGeneral(List<num> values) {
  for (final e in countsFor(values).entries) {
    print('${e.key}: ${e.value}');
  }
}

List<num> SelectionSort(List<num> values) {

  final a = [...values];
  for (var i = 0; i < a.length - 1; i++) {
    var minimum = i;
    for (var j = i + 1; j < a.length; j++) {
      if (a[j] < a[minimum]) minimum = j;
    }
    final temp = a[i];
    a[i] = a[minimum];
    a[minimum] = temp;
  }
  return a;
}

String readText(String label) {
  stdout.write('$label: ');
  final s = stdin.readLineSync();
  if (s == null) throw const FormatException('Input ended early');
  return s.trim();
}

List<int> readValues() {
  final text = readText('Integers separated by spaces');
  return text.isEmpty
      ? <int>[]
      : text.split(RegExp(r'\s+')).map(int.parse).toList();
}

void check(bool ok) {
  if (!ok) throw StateError('Self-test failed');
}

void selfTest() {
  check(getMin([7, -2, 4]) == -2 && getMin([9]) == 9);
  check(
    getSecondSmallest([1, 1, 2]) == 2 &&
        getSecondSmallest([5, 3, 4]) == 4 &&
        getSecondSmallest([-3, -1, -2]) == -2,
  );
  check(hasValue([1, 3], 3) && !hasValue([], 1));
  check(CalculateEven([2, 3, -4, 0]) == -2 && CalculateEven([]) == 0);
  check(gradesFor([80, 70, 60, 50, 40, 39]).join(',') == 'A,A,B,C,D,F');
  final r = scoreAnalysis([2, 2, 2]);
  check(r.average == 2 && r.aboveOrEqual == 3 && r.below == 0);
  check(
    reversedCopy([1, 2, 3]).join(' ') == '3 2 1' && reversedCopy([]).isEmpty,
  );
  check(distinctNumbers([3, 1, 3, 2, 1]).join(' ') == '3 1 2');
  check(countsFor([2, 2, 3, 2, 3])[2] == 3 && countsFor([]).isEmpty);
  final original = <num>[3, 1, 2, 1];
  check(
    SelectionSort(original).join(',') == '1,1,2,3' &&
        original.first == 3 &&
        SelectionSort([]).isEmpty,
  );
  var rejected = false;
  try {
    getSecondSmallest([1, 1]);
  } on ArgumentError {
    rejected = true;
  }
  check(rejected);
  print('Assignment 3 self-tests passed');
}

void main(List<String> args) {
  if (args.contains('--self-test')) {
    selfTest();
    return;
  }
  try {
    final q = args.isEmpty
        ? int.parse(readText('Question 1-10'))
        : int.parse(args.first);
    if (q < 1 || q > 10) throw ArgumentError('Question must be 1-10');
    final a = readValues();
    switch (q) {
      case 1:
        print(getMin(a));
        break;
      case 2:
        print(getSecondSmallest(a));
        break;
      case 3:
        containsValue(a, num.parse(readText('Target')));
        break;
      case 4:
        print(CalculateEven(a));
        break;
      case 5:
        assignGrades(a);
        break;
      case 6:
        analyzeScores(a);
        break;
      case 7:
        reverseArray(a);
        break;
      case 8:
        getDistinctNumbers(a);
        break;
      case 9:
        CountGeneral(a);
        break;
      case 10:
        print(SelectionSort(a).join(' '));
        break;
    }
  } on FormatException catch (e) {
    stderr.writeln('Invalid input: ${e.message}');
    exitCode = 1;
  } on ArgumentError catch (e) {
    stderr.writeln('Invalid input: ${e.message}');
    exitCode = 1;
  }
}
