import 'package:flutter/material.dart';

class Ditelviewpage extends StatefulWidget {
  const Ditelviewpage({super.key});

  @override
  State<Ditelviewpage> createState() => _DitelviewpageState();
}

class _DitelviewpageState extends State<Ditelviewpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: SingleChildScrollView(
        
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  height: 650,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),bottomRight: Radius.circular(20)),
                     boxShadow: [BoxShadow(color: Colors.greenAccent.shade200,blurRadius: 10)],
                    color: const Color.fromARGB(255, 255, 255, 255)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back,size: 50,color: const Color.fromARGB(255, 45, 218, 134),)),
                        Spacer(),
                         Card(
                          child: Icon(Icons.favorite,size: 50,color: const Color.fromARGB(255, 45, 218, 134),)),
                        Spacer(),
                        Card(child: Icon(Icons.settings,size: 50,color: const Color.fromARGB(255, 45, 218, 134),)),
                        Spacer(),
                        Card(child: Icon(Icons.pin_drop,size: 50,color: const Color.fromARGB(255, 45, 218, 134),)),
                        Spacer(),
                        Card(child: Icon(Icons.home,size: 50,color: const Color.fromARGB(255, 45, 218, 134),)),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(height: 650,width: 300,
                  decoration: BoxDecoration(
                   borderRadius: BorderRadius.only(bottomLeft:Radius.circular(40),
                    ),
                    boxShadow: [BoxShadow(color: Colors.greenAccent.shade200,blurRadius: 20)],
                    image: DecorationImage(image: AssetImage('assets/t14.png'),fit: BoxFit.cover)
                  ),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20,right: 20,top: 20,bottom: 10),
              child: Row(
                children: [
                  Text('Angelica',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 30),
                  ),Spacer(),
                  Text('\$500',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25,color: const Color.fromARGB(255, 51, 225, 141)),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20,top: 10),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Malesiya',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 25,color: const Color.fromARGB(255, 43, 206, 127))),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Container(
                        height: 50,width: 190,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 78, 235, 159),
                          borderRadius: BorderRadius.only(topRight: Radius.circular(30),bottomLeft: Radius.circular(30))
                        ),
                        child: Center(child: Text('Bye Naw',style:TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.white) ,)),
                      ),
                      SizedBox(width: 40,),
                      Text('Descrption',style: TextStyle(fontWeight: FontWeight.w500,fontSize: 20)),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
   
    );
  }
}