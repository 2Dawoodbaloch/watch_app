import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:watch_app/helper/constants/app_colors.dart';
import 'package:watch_app/helper/constants/app_strings.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Step 1: Declare variables at CLASS LEVEL

String dateFormatted = "";
String timeFormatted = "";
  // Step 2: Declare Timer
Timer? _timer;


  // Step 3: Initialize in initState
@override
  void initState() {
    // TODO: implement initState
    super.initState();
   updateDateTime();
   startTimer();
  }


  // Step 4: Create timer method

void startTimer() {
  _timer = Timer.periodic(Duration(seconds: 1), (Timer timer) {
    updateDateTime();
  });
}
  // Step 5: Update time method
void updateDateTime(){
  DateTime now = DateTime.now();
  setState(() {
    dateFormatted = DateFormat.yMMMMd().format(now);
    timeFormatted = DateFormat('jm').format(now);
  });
}


  // Step 6: Dispose timer
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text(AppStrings.appName)),
      ),
      body: Center(
        child: Container(
          width: 250,
          height: 300,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 300,
                width: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage("assets/images/moon.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center, // Added
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        Text(
                          dateFormatted,
                          style: TextStyle(
                            color: AppColors.onSurface,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10), // Spacing
                        Text(
                          timeFormatted,
                          style: TextStyle(
                            color: AppColors.onSurface,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}