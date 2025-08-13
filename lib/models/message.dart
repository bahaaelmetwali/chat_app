import 'package:chat_app/constants.dart';

class Message {
  final String message;
    final String email;

  Message({required this.message,required this.email});


  factory Message.fromjson(json) {
    return Message(message: json[Kmessage], email: json[Kid]);
  }
}
