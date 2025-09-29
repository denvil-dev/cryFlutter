import 'package:crud/controllers/chatController.dart';
import 'package:crud/ui/home/addEdit.dart';
import 'package:crud/ui/home/widget/component.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homepage extends StatelessWidget {
  final Chatcontroller cc = Get.find();
  Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("WhatsApp"), centerTitle: true),
      backgroundColor: Color(const Color.fromARGB(255, 237, 237, 218).value),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            InputText(),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: cc.chatList.length,
                  itemBuilder: (BuildContext context, int index) {
                    final chat = cc.chatList[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 4.0),
                      child: ListTile(
                        leading: CircleAvatar(child: Icon(Icons.person)),
                        title: Text(chat.name),
                        subtitle: Text(chat.message),
                        onLongPress: () => {print("Presionado")},

                        trailing: CircleAvatar(
                          radius: 10,
                          child: Text(
                            chat.pending.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),

                          backgroundColor: Color(Colors.green.value),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(Addedit());
        },
        child: Icon(Icons.message),
        backgroundColor: Color(Colors.green.value),
      ),
    );
  }
}
