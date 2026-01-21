import 'package:flants_app/pages/loginpage.dart';
import 'package:flutter/material.dart';
class Splashscreenpage extends StatefulWidget {
  const Splashscreenpage({super.key});
@override
  State<Splashscreenpage> createState() => _SplashscreenpageState();
}
class _SplashscreenpageState extends State<Splashscreenpage> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 4),(){
      // ignore: use_build_context_synchronously
      Navigator.push(context,
       MaterialPageRoute(builder: (context) => Login(),
       ),
       );

    });
   
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
  body: Container(
        color: Colors.white38,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
          children: [
              Image.asset('assets/t7.png'),
          Text('Plants App',style: 
          TextStyle(fontSize: 50,fontWeight:
           FontWeight.bold,color:  const Color.fromARGB(255, 60, 211, 138)),
           ),
             ],
          ),
        ),
      ),
    );
  }
}