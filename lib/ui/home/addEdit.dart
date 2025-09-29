import 'package:crud/controllers/chatController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Addedit extends StatelessWidget {
  final Chatcontroller cc = Get.find();
  Addedit({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController? nameController = TextEditingController();
    TextEditingController? messageController = TextEditingController();
    TextEditingController? numberController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Add"), centerTitle: true),
      body: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(hintText: "Enter Name"),
          ),
          TextField(
            controller: messageController,

            decoration: InputDecoration(hintText: "Enter Message"),
          ),

          TextField(
            controller: numberController,
            decoration: InputDecoration(hintText: "Pending"),
          ),
          Text(nameController.text.trim()),
          ElevatedButton(
            onPressed: () {
              cc.addChat(
                nameController.text,
                messageController.text,
                int.parse(numberController.text),
              );
              Get.back();
            },
            child: Text("Send"),
          ),
        ],
      ),
    );
  }
}
