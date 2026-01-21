import 'package:flants_app/pages/listTile.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: 
      BottomNavigationBar(items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home,color: const Color.fromARGB(255, 54, 226, 143),size: 30,),label: ""),
         BottomNavigationBarItem(icon: Icon(Icons.settings,color: const Color.fromARGB(255, 44, 195, 122),size: 30,),label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite,color: const Color.fromARGB(255, 45, 206, 128),size: 30,),label: ""),
      ]),
      body: SingleChildScrollView(scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Stack(
              children: [
            Container(
                  height: 300,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 37, 229, 133),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                ),
        Padding(
                  padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(
                        Icons.menu,
                        size: 40,
                        color: Colors.white38
                      ),
                      CircleAvatar(
                        radius: 30,
                        backgroundImage:
                            AssetImage('assets/t2.png'),
                      ),
                    ],
                  ),
                ),
         const Padding(
                  padding: EdgeInsets.only(left: 20, top: 150),
                  child: Text(
                    'Hi Uishopy!',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
         Padding(
                  padding:
                      const EdgeInsets.only(top: 260, left: 20, right: 20),
                  child: Card(elevation: 4,shadowColor: Colors.greenAccent,
                    child: Container(
                      height: 70,
                     decoration: BoxDecoration( color: Colors.white,
                     borderRadius: BorderRadius.circular(10),
                      boxShadow: [BoxShadow(color: Colors.greenAccent,)]),
                       child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: TextFormField(
                                decoration: const InputDecoration(
                                  hintText: 'Search',
                                  hintStyle: TextStyle(
                                    fontSize: 20,
                                    color: Colors.green,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(right: 20),
                            child: Icon(
                              Icons.search,
                              size: 30,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,right: 10,top: 10),
              child: Row(
                children: [
                 Text('Recomended',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                  Spacer(),
                  Container(
                    height: 30,
                    width: 80,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 63, 211, 139),
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Center(child: Text('More',style: TextStyle(color: Colors.white),)),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              width: double.maxFinite,
             height: 250,
              child: Builder(
                builder: (context) {
                  return ListView(
                    scrollDirection: Axis.horizontal,
                   children: [
                   listTile(ImagePath: "assets/t7.png", price: '\$300', name: 'SAMANTHA', country: 'Malesiya'),
                     SizedBox(width: 10,),
                    listTile(ImagePath: "assets/t5.png", price: '\$500', name: 'SAMANTHA', country: 'Malesiya'),
                  SizedBox(width: 10,),
                     listTile(ImagePath: "assets/10.png", price: '\$400', name: 'SAMANTHA', country: 'Malesiya'),
                   SizedBox(width: 10,),
                      listTile(ImagePath: "assets/t1.png", price: '\$600', name: 'SAMANTHA', country: 'Malesiya'),
                   ],
                  );
                }
              ),
            ),
          ),
           Padding(
              padding: const EdgeInsets.only(left: 10,right: 10),
              child: Row(
                children: [
                 Text('Featured Plants',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                  Spacer(),
                  Container(
                    height: 30,
                    width: 80,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 63, 211, 139),
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Center(child: Text('More',style: TextStyle(color: Colors.white),)),
                  ),
                ],
              ),
            ),
            Container(
              height: 200,
              child: SingleChildScrollView(scrollDirection: Axis.horizontal,
              child:
               Padding(
                 padding: const EdgeInsets.only(left: 10,right: 10),
                 child: Row(
                   children: [
                     Card(elevation: 2,
                       child: Container(
                        height:170,width: 220,decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/t15.png'),fit: BoxFit.contain)
                       ),
                        ),
                     ),SizedBox(width: 10,),
                      Card(elevation: 3,
                        child: Container(
                        height:170,width: 220,decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/t2.png'),fit: BoxFit.contain)
                         ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      Card(elevation: 3,
                        child: Container(
                        height:170,width: 220,decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(image: AssetImage('assets/t4.png'),fit: BoxFit.contain)
                        ),
                        ),
                      ),
                   ],
                 ),
               ),),
            ),
           
          ]
        ),
      ),
    );
  }
}