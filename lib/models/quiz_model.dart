class QuizModel {
  final String img;
  final String title;
  final String disc;
  QuizModel({required this.img, required this.title, required this.disc});
}

List<String> names = ['Flutter', 'Dart','Java'];
List<String> images = ['assets/images/ChatGPT Image 25 فبراير 2026، 06_30_42 ص.png' ,'assets/images/ChatGPT Image 25 فبراير 2026، 06_27_08 ص.png','assets/images/ChatGPT Image 25 فبراير 2026، 06_23_32 ص.png'];
//List<List<QuizModel>> names = [flutter, dart];

List<QuizModel> flutter = [
  QuizModel(
    img: 'assets/images/ChatGPT Image 25 فبراير 2026، 06_30_42 ص.png',
    title: 'Flutter',
    disc: 'Quiz about basics of flutter',
  ),
   QuizModel(
    img: 'assets/images/ChatGPT Image 25 فبراير 2026، 06_27_08 ص.png',
    title: 'Dart',
    disc: 'Quiz about basics of dart',
  ),
    QuizModel(
    img: 'assets/images/ChatGPT Image 25 فبراير 2026، 06_23_32 ص.png',
    title: 'Java',
    disc: 'Quiz about basics of Java',
  ),


];

