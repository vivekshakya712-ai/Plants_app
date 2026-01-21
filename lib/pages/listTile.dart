import 'package:flants_app/pages/Ditelviewpage.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class listTile extends StatelessWidget {
   listTile({
    super.key,
   
    required this.ImagePath,
    required this.price,
    required this.name,
    required this.country,
  }) ;
 
  String ImagePath;
  String price;
  String name;
  String country;

  @override
  Widget build(BuildContext context) {
    return 
       GestureDetector(
        onTap: () {
          
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Ditelviewpage()));
        },
         child: Column(
              children: [
                Card(elevation: 5,
                  child: Container(
                    height: 240,width: 180,decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(20),
                     
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 150,width: 150,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage(ImagePath),fit: BoxFit.cover)
                          ),
                          ),
                          SizedBox(height: 5,),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SizedBox(
                              height: 30,width: 160,
                              child: Row(
                                children: [
                                  Text(name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                                  SizedBox(width: 20,),
                                  Text(price,style: TextStyle(fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 46, 199, 125)),),
                                ],
                              ),
                              
                            ),
                          ),
                          Text(country,style: TextStyle(fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 56, 195, 128),fontSize: 18),)
                      ],
                    ),
                  ),
                )
              ],
            ),
       );

    
  }
}