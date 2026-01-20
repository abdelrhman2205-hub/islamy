import 'package:flutter/material.dart';
import 'package:islami_c17/ui/screens/hadeth_details/hadeth_details.dart';
import 'package:islami_c17/ui/screens/intro_screen/Intro_screen_five.dart';
import 'package:islami_c17/ui/screens/intro_screen/intro_screen_four.dart';
import 'package:islami_c17/ui/screens/intro_screen/intro_screen_three.dart';
import 'package:islami_c17/ui/screens/intro_screen/intro_screen_tow.dart';
import 'package:islami_c17/ui/screens/intro_screen/welcome_to_islami.dart';
import 'package:islami_c17/ui/screens/main/main.dart';
import 'package:islami_c17/ui/screens/splash/splash.dart';
import 'package:islami_c17/ui/screens/sura_details/sura_details.dart';
import 'package:islami_c17/ui/utils/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // theme: ThemeData(canvasColor: AppColors.gold),
      routes: {
        Splash.routeName: (_) => Splash(),
        routes.WelcomeToIslami: (_) => WelcomeToIslami(),
        Main.routeName: (_) => Main(),
        SuraDetails.routeName: (_) => SuraDetails(),
        HadethDetails.routeName: (_) => HadethDetails(),
        routes.introScreenTow: (_) => IntroScreenTow(),
        routes.introScreenThree: (_) => IntroScreenThree(),
        routes.introScreenFour: (_) => IntroScreenFour(),
        routes.introScreenFive: (_) => IntroScreenFive(),
      },
      initialRoute: Splash.routeName,
    );
  }
}

///Extensions in dart???
