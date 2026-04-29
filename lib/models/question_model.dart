class QuestionModel {
  final String ques;
  final String correctAnswer;
  final List<String> answers;
  QuestionModel({
    required this.ques,
    required this.answers,
    required this.correctAnswer,
  });
}
List<QuestionModel> quizQuestion = [
  QuestionModel(
    ques: "What is Flutter?",
    answers: [
      "A programming language",
      "A mobile UI framework",
      "A database",
      "An operating system"
    ],
    correctAnswer: "A mobile UI framework",
  ),
  QuestionModel(
    ques: "Which language is used by Flutter?",
    answers: [
      "Java",
      "Kotlin",
      "Dart",
      "Swift"
    ],
    correctAnswer: "Dart",
  ),
  QuestionModel(
    ques: "Which widget is used for immutable UI?",
    answers: [
      "StatefulWidget",
      "Container",
      "StatelessWidget",
      "Scaffold"
    ],
    correctAnswer: "StatelessWidget",
  ),
  QuestionModel(
    ques: "Which method rebuilds the UI in StatefulWidget?",
    answers: [
      "build()",
      "createState()",
      "setState()",
      "initState()"
    ],
    correctAnswer: "setState()",
  ),
  QuestionModel(
    ques: "Which widget is used to create scrollable lists?",
    answers: [
      "Column",
      "Row",
      "ListView",
      "Stack"
    ],
    correctAnswer: "ListView",
  ),
];
List<QuestionModel> dartQuestions = [
  QuestionModel(
    ques: "What type of language is Dart?",
    answers: [
      "Compiled only",
      "Interpreted only",
      "Object-Oriented",
      "Markup Language"
    ],
    correctAnswer: "Object-Oriented",
  ),
  QuestionModel(
    ques: "Which keyword is used to declare a variable in Dart?",
    answers: [
      "var",
      "let",
      "define",
      "int"
    ],
    correctAnswer: "var",
  ),
  QuestionModel(
    ques: "Which keyword is used to define a constant in Dart?",
    answers: [
      "final",
      "const",
      "static",
      "immutable"
    ],
    correctAnswer: "const",
  ),
  QuestionModel(
    ques: "Which function is the entry point of every Dart program?",
    answers: [
      "start()",
      "main()",
      "run()",
      "init()"
    ],
    correctAnswer: "main()",
  ),
  QuestionModel(
    ques: "Which symbol is used for string interpolation in Dart?",
    answers: [
      "&",
      "#",
      "\$",
      "@"
    ],
    correctAnswer: "\$",
  ),


];
List<QuestionModel> javaQuestions = [
  QuestionModel(
    ques: "What type of language is Java?",
    answers: [
      "Procedural only",
      "Object-Oriented",
      "Markup Language",
      "Assembly Language"
    ],
    correctAnswer: "Object-Oriented",
  ),
  QuestionModel(
    ques: "Which method is the entry point in Java?",
    answers: [
      "start()",
      "main()",
      "run()",
      "init()"
    ],
    correctAnswer: "main()",
  ),

];
List<List<QuestionModel>> questions=[
  quizQuestion,dartQuestions,javaQuestions
];
