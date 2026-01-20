import 'package:flutter/material.dart';
import 'package:islami_c17/ui/utils/app_colors.dart';
import 'package:islami_c17/ui/utils/app_routes.dart';
import 'package:islami_c17/ui/utils/app_styles.dart';

import '../../utils/app_assets.dart';

class WelcomeToIslami extends StatelessWidget {
  const WelcomeToIslami({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.lightBlack,
      child: Column(
        children: [
          Image.asset(AppAssets.islamiLogo),
          Image.asset(AppAssets.welcomeText),
          SizedBox(height: 80),
          Text("Welcome To Islmi App", style: AppStyles.goldBold20),
          SizedBox(height: 80),

          Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 18,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(35),
                      ),
                    ),
                    SizedBox(width: 11),
                    for (int i = 0; i < 4; i++) ...[
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      ),
                      if (i != 3) SizedBox(width: 11),
                    ],
                  ],
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, routes.introScreenTow);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  backgroundColor: Colors.transparent,
                ),
                child: Text('Next', style: AppStyles.goldBold20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
