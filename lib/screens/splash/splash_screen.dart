import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sunuTask/core/constants/app_strings.dart';
import 'package:sunuTask/screens/home/home_screen.dart';
import 'package:sunuTask/screens/onboarding/onboarding_screen.dart';
import 'package:sunuTask/services/storage_service.dart';

import '../../core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool _showLogo=false;
  bool _showText=false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _startAnimations();
    _startTimer();
  }

  @override
  void dispose() {
   _timer?.cancel();
    super.dispose();
  }
  void _startAnimations(){
    Future.delayed(Duration(milliseconds: 100),(){
      if(mounted){
        setState(() =>_showLogo=true);
      }
    });

    Future.delayed(Duration(milliseconds: 2000),(){
      if(mounted){
        setState(() =>_showText=true);
      }

    });
  }
  
  void _startTimer(){
    _timer=Timer(Duration(seconds: 3),_navigateToNextScreen);
  }
  void _navigateToNextScreen(){
    if(!mounted)return;
     final bool onboardingcomplete=StorageService.instance.isOnboardingComplete;
     
     /*Navigator.pushReplacement(context,MaterialPageRoute<void>(
         builder:(context)=> onboardingcomplete
         ? const HomeScreen()
         :const OnboardingScreen(),
         ),
     );

      */
    Navigator.pushReplacement(context,
        PageRouteBuilder(
            pageBuilder: (context,animation,secondaryAnimation)=>
            onboardingcomplete
                ? const HomeScreen()
                :const OnboardingScreen(),
            transitionsBuilder: (context,animation,secondaryAnimation,child){
              return FadeTransition(
                  opacity: animation,
                child: child,
              );
            },
          transitionDuration: Duration(milliseconds: 300)
         ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildLogo(),
            SizedBox(
              height: 24,
            ),
            _buildAppName(),
            SizedBox(
              height: 8,
            ),
            _buildAppSlogan(),
            SizedBox(
              height: 48,
            ),
            _buildLoadingIndicator(),
          ],
        ),
      ),
    );
  }
  Widget _buildLogo() {
    return AnimatedOpacity(
      opacity: _showLogo ? 1 : 0,
      duration: Duration(milliseconds: 1500),
      curve: Curves.easeIn,
      child: AnimatedScale(
        scale: _showLogo ? 1 : 0,
        duration: Duration(milliseconds: 1500),
        curve: Curves.easeOut,
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primaryLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withAlpha(190),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Icon(
            Icons.task_alt,
            color: Colors.white.withAlpha(180),
            size: 72,
          ),
        ),
      ),
    );
  }


  Widget _buildAppName() {
    return AnimatedOpacity(
      opacity: _showText ? 1 : 0,
      duration: Duration(milliseconds: 1500),
      child: Text(
        AppStrings.appName,
        style: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
          color: AppColors.textPrimary,
          shadows: [
            Shadow(
              color: AppColors.primary.withAlpha(120),
              blurRadius: 8,
              offset: Offset(2, 2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppSlogan() {
    return AnimatedOpacity(
      opacity: _showText ? 1 : 0,
      duration: Duration(milliseconds: 1500),
      child: Text(
        AppStrings.appSlogan,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 18,
          color: AppColors.textSecondary,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return AnimatedOpacity(
      opacity: _showText ? 1 : 0,
      duration: Duration(milliseconds: 1500),
      child: SizedBox(
        width: 32,
        height: 32,
        child: CircularProgressIndicator(
          strokeWidth: 6.0,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
        ),
      ),
    );
  }


}
