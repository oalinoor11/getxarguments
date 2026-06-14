
import 'package:get/get.dart';

import 'QuizScreen.dart';
import 'ResultScreen.dart';

class AppRoutes {
  static const String QUIZSCREEN = "/quizscreen";
  static const String RESULTSCREEN = "/resultscreen";

  static List<GetPage> routes = [
    GetPage(
        name: QUIZSCREEN,
        page: () => QuizScreen(),
        transitionDuration: Duration(milliseconds: 100),
        transition: Transition.cupertino),
    GetPage(
        name: RESULTSCREEN,
        page: () => ResultScreen(),
        transitionDuration: Duration(milliseconds: 100),
        transition: Transition.cupertino),
  ];
}