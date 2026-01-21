import 'package:flants_app/pages/homepage.dart';
import 'package:flutter/material.dart';
// ignore: camel_case_types
class Login extends StatefulWidget {
    Login({super.key,});


  @override
  State< Login> createState() => _LoginState();
}
// ignore: camel_case_types
class _LoginState extends State< Login> {
  TextEditingController namecontroller = TextEditingController();
   TextEditingController passwordcontroller = TextEditingController();
   final keyform = GlobalKey<FormState>();
   bool loading = false;
  
  
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
     
      body:Padding(
        padding: const EdgeInsets.all(20),
        child: Center(child: Form(
          key: keyform,
          child: Column(crossAxisAlignment: CrossAxisAlignment.center,
            children: [
          
          Text('Login',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
          SizedBox(height: 20,),
          TextFormField(
            controller: namecontroller,
            validator: (value) {
              if(value==null||value.isEmpty){
                return'enter your name';
              }
            },
            decoration: InputDecoration(
              hintText: 'name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10)
              )
            ),
          ),
           SizedBox(height: 20,),
          TextFormField(
            obscureText: true,
            controller: passwordcontroller,
            validator: (value) {
              if(value==null||value.isEmpty){
                return'enter your password';
              }
            },
            decoration: InputDecoration(
              hintText: 'password',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10)
              )
            ),
          ),
          SizedBox(height: 30,),
          ElevatedButton(onPressed: (){
            if(keyform.currentState!.validate()){
              setState(() {
                loading=true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('login successfully'))
              );
              print(namecontroller.text);
               print(passwordcontroller.text);
            }else{
               setState(() {
                loading=false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(backgroundColor: Colors.red,
                  content: Text('fill form'))
              );
            }
          },
          style: ElevatedButton.styleFrom(fixedSize: Size(350, 50),backgroundColor: Colors.blue,shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10)
          )),
           child:loading?Center(child: CircularProgressIndicator(),):
            Text('login',style: TextStyle(fontSize: 18,color: Colors.white),))
               
          ],),
        ),),
      )
    );
  }
}