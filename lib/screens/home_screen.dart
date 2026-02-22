import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_14/widget/custom_button.dart';
import 'package:task_14/widget/custom_elevated_button.dart';

import '../widget/custom_menuitem.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF212121),
      appBar: AppBar(
        backgroundColor:Color(0xFF212121) ,
        leading: Icon(Icons.arrow_back,color: Colors.white,),
        actions: [
          Icon(Icons.sunny,color: Colors.white,)
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Stack(
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage(
                    "images/munirp1.jpeg",
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Color(0xff1C1C1E),
                        width: 3,
                      ),
                    ),
                    child:  Icon(
                      Icons.edit,
                      size: 15,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            Text("munir",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white
            ),),
            Text("munir@gmail.com",style:
              TextStyle(
                fontSize: 25,
                color: Color(0xFF515254),
              ),),
            SizedBox(height: 15,),
            CustomElevatedButton(btntxt: "Upgrade to PRO"),
            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                  itemBuilder: (context,index){
                return CustomButton(item:menuItems[
                  index
                ] );
              })
            )
          ],
        ),
      ),
    );
  }
}
