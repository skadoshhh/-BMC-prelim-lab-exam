import 'dart:io';

// Ito yung nagfufunction para ma compute ang average
double computeAverage(List<double> scores) {
  double total = 0;

  for (double score in scores) {
    total += score;
  }

  return total / scores.length;
}

void main() {
  // Ask for the student's name
  stdout.write("Enter student's name: ");
  String name = stdin.readLineSync() ?? "";

  // Dito nag tatanong ng age at nag vavalidate din ng tamang dapat iinsert
  int? age;
  while (age == null) {
    stdout.write("Enter student's age: ");
    age = int.tryParse(stdin.readLineSync() ?? "");

    if (age == null) {
      print("Invalid input. Please enter a number for age.");
    }
  }

  // Listahan ng mga quizes
  List<double> scores = [];

  // Dito nag vavalidate kung tama ba yung iniinsert mo
  for (int i = 1; i <= 3; i++) {
    double? score;

    while (score == null) {
      stdout.write("Enter quiz score $i: ");
      score = double.tryParse(stdin.readLineSync() ?? "");

      if (score == null) {
        print("Invalid input. Please enter a number for the score.");
      }
    }

    scores.add(score);
  }

  // Dito cinacalculate lahat ng grades tas kinoconvert into average
  double average = computeAverage(scores);

  // Dinedefine kung pass o fail
  String result;
  String remark;

  if (average >= 75) {
    result = "Passed";
    remark = "Good job! Keep up the good work.";
  } else {
    result = "Failed";
    remark = "Keep on working hard!!";
  }

  // Nag didisplay ng final result
  print("\n===== Student Performance =====");
  print("Student Name: $name");
  print("Age: $age");
  print("Quiz Scores: $scores");
  print("Average Score: ${average.toStringAsFixed(2)}");
  print("Result: $result");
  print("Remark: $remark");
  print("===============================");
}