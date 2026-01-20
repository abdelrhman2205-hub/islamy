import 'package:flutter/material.dart';
import '../../utils/app_assets.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_routes.dart';
import '../../utils/app_styles.dart';

class IntroScreenTow extends StatelessWidget {
  const IntroScreenTow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.lightBlack,
      child: Column(
        children: [
          Image.asset(AppAssets.islamiLogo),
          Image.asset(AppAssets.frem3),
          SizedBox(height: 40),
          Text("Welcome To Islami", style: AppStyles.goldBold20),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("We Are Very Excited To Have You In Our Community", style: AppStyles.goldBold20),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              TextButton(
                  onPressed: (){
                    Navigator.pop(context, routes.WelcomeToIslami);
                  }, child: Text(
                'Back',style: AppStyles.goldBold20,)),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 11),
                    Container(
                      width: 18,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(35),
                      ),
                    ),
                    SizedBox(width: 11),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      ),
                    SizedBox(width: 11),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 11),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, routes.introScreenThree);
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  backgroundColor: Colors.transparent,
                ),
                child: Text('Next', style: AppStyles.goldBold20),
              )

            ],
          ),

        ],
      ),
    );
  }
}
