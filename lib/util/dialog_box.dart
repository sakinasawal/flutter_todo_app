import 'package:flutter/material.dart';
import 'package:flutter_todo_app/util/button.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;

  DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow,
      content: Container(
          height: 120,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // get user input
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Add a new task",
                  ),
              ),

              // button -> save + cancel
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // save button
                  ButtonCustom(
                    text: "Save", 
                    onPressed: onSave
                  ),

                  const SizedBox(width:8), 

                  // cancel button
                  ButtonCustom(
                    text: "Cancel", 
                    onPressed: onCancel
                  ),
                ],
              )
            ],
          )
      ),
    );
  }
}