import 'package:crud/models/chatModel.dart';
import 'package:get/get.dart';

class Chatcontroller extends GetxController {
  var chatList = <chat>[].obs;

  void addChat(String name, String message, int pending) {
    chatList.add(chat(name: name, message: message, pending: pending));
  }

  void editChat(String name, String message, int pending, int index) {
    chatList[index] = chat(name: name, message: message, pending: pending);
  }

  void deleteChat(int index) {
    chatList.removeAt(index);
  }
}
