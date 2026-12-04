import 'dart:io';

num getMin(List<num> values) {
  num result = values[0];
  for (int i = 1; i < values.length; i++) {
    if (values[i] < result) {
      result = values[i];
    }
  }
  return result;
}

num getSecondSmallest(List<num> values) {
  num smallest = getMin(values);
  num? second;
  for (int i = 0; i < values.length; i++) {
    if (values[i] != smallest && (second == null || values[i] < second)) {
      second = values[i];
    }
  }
  if (second == null) {
    return smallest;
  }
  return second;
}

void containsValue(List<num> values, num target) {
  bool found = false;
  for (int i = 0; i < values.length; i++) {
    if (values[i] == target) {
      found = true;
    }
  }
  if (found) {
    print('Yes');
  } else {
    print('No');
  }
}

int CalculateEven(List<int> values) {
  int total = 0;
  for (int i = 0; i < values.length; i++) {
    if (values[i] % 2 == 0) {
      total += values[i];
    }
  }
  return total;
}

void assignGrades(List<num> scores) {
  num best = getMin(scores);
  for (int i = 0; i < scores.length; i++) {
    if (scores[i] > best) {
      best = scores[i];
    }
  }
  for (int i = 0; i < scores.length; i++) {
    String grade;
    if (scores[i] >= best - 10) {
      grade = 'A';
    } else if (scores[i] >= best - 20) {
      grade = 'B';
    } else if (scores[i] >= best - 30) {
      grade = 'C';
    } else if (scores[i] >= best - 40) {
      grade = 'D';
    } else {
      grade = 'F';
    }
    print('Student ${i + 1}: score ${scores[i]}, grade $grade');
  }
}

void analyzeScores(List<num> scores) {
  num total = 0;
  for (int i = 0; i < scores.length; i++) {
    total += scores[i];
  }
  double average = total / scores.length;
  int above = 0;
  int below = 0;
  for (int i = 0; i < scores.length; i++) {
    if (scores[i] >= average) {
      above++;
    } else {
      below++;
    }
  }
  print('Average: $average');
  print('Above or equal: $above');
  print('Below: $below');
}

void reverseArray(List<int> values) {
  for (int i = values.length - 1; i >= 0; i--) {
    stdout.write('${values[i]} ');
  }
  print('');
}

void getDistinctNumbers(List<num> values) {
  List<num> distinct = [];
  for (int i = 0; i < values.length; i++) {
    bool exists = false;
    for (int j = 0; j < distinct.length; j++) {
      if (distinct[j] == values[i]) {
        exists = true;
      }
    }
    if (!exists) {
      distinct.add(values[i]);
    }
  }
  print('Distinct count: ${distinct.length}');
  for (int i = 0; i < distinct.length; i++) {
    stdout.write('${distinct[i]} ');
  }
  print('');
}

void CountGeneral(List<num> values) {
  List<num> done = [];
  for (int i = 0; i < values.length; i++) {
    if (done.contains(values[i])) {
      continue;
    }
    int count = 0;
    for (int j = 0; j < values.length; j++) {
      if (values[j] == values[i]) {
        count++;
      }
    }
    print('${values[i]}: $count');
    done.add(values[i]);
  }
}

void SelectionSort(List<num> values) {
  for (int i = 0; i < values.length - 1; i++) {
    int minIndex = i;
    for (int j = i + 1; j < values.length; j++) {
      if (values[j] < values[minIndex]) {
        minIndex = j;
      }
    }
    num temp = values[i];
    values[i] = values[minIndex];
    values[minIndex] = temp;
  }
  for (int i = 0; i < values.length; i++) {
    stdout.write('${values[i]} ');
  }
  print('');
}

void main() {
  stdout.write('Question number (1-10): ');
  int q = int.parse(stdin.readLineSync()!);
  stdout.write('Enter integers separated by spaces: ');
  List<String> parts = stdin.readLineSync()!.trim().split(' ');
  List<int> a = [];
  for (int i = 0; i < parts.length; i++) {
    if (parts[i] != '') {
      a.add(int.parse(parts[i]));
    }
  }
  if (a.isEmpty) {
    print('The list is empty.');
    return;
  }

  if (q == 1) {
    print(getMin(a));
  } else if (q == 2) {
    print(getSecondSmallest(a));
  } else if (q == 3) {
    stdout.write('Enter the number to search for: ');
    num target = num.parse(stdin.readLineSync()!);
    containsValue(a, target);
  } else if (q == 4) {
    print(CalculateEven(a));
  } else if (q == 5) {
    assignGrades(a);
  } else if (q == 6) {
    analyzeScores(a);
  } else if (q == 7) {
    reverseArray(a);
  } else if (q == 8) {
    getDistinctNumbers(a);
  } else if (q == 9) {
    CountGeneral(a);
  } else if (q == 10) {
    SelectionSort(a);
  } else {
    print('Choose a question from 1 to 10.');
  }
}
