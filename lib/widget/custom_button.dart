import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_14/widget/item.dart';

class CustomButton extends StatelessWidget {
  final Item item;

  const CustomButton({
    super.key,
     required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: SizedBox(
          width: 300,
          child: Container(
            decoration: BoxDecoration(
              color:  Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(30),
            ),
            child: ListTile(
              contentPadding:  EdgeInsets.symmetric(horizontal: 20, vertical: 3),
              leading: Icon(item.icon, color: Colors.white70),
              title: Text(item.title,

                style:  TextStyle(color: Colors.white, fontSize: 16),
              ),
              trailing:  Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 18),
            ),
          ),
        ),
      ),
    );
  }
}