import 'dart:math';

import 'package:flutter/material.dart';
import 'package:islami_c17/ui/utils/app_colors.dart';

import '../../../../utils/app_assets.dart';

class Sepha extends StatefulWidget {
  const Sepha({super.key});

  @override
  State<Sepha> createState() => _SephaState();
}

class _SephaState extends State<Sepha> {
  int counter = 0;
  double angle = -1.57;
  final double radius = 150;
  final int maxCount = 30;

  void onSebhaTap() {
    setState(() {
      counter++;

      if (counter > maxCount) {
        counter = 1;
        angle = -pi / 2;
      } else {
        angle += (2 * pi) / maxCount;
      }
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.backgroundHadth),
          fit: BoxFit.fill,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(AppAssets.islamiLogo),
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
            style: TextStyle(fontSize: 36, color: AppColors.white),
          ),
          const SizedBox(height: 30),
          GestureDetector(
            onTap: onSebhaTap,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  AppAssets.SebhaBody,
                  width: 300,
                  height: 300,
                  fit: BoxFit.contain,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "سبحان الله",
                      style: TextStyle(color: AppColors.white, fontSize: 22),
                    ),
                    SizedBox(height: 8),
                    Text(
                      counter.toString(),
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                Positioned(
                  left: 150 + radius * cos(angle) - 25,
                  top: 150 + radius * sin(angle) - 25,
                  child: Transform.rotate(
                    angle: angle + pi / 2,
                    child: Image.asset(
                      AppAssets.sebhaHead,
                      width: 50,
                      height: 50,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
