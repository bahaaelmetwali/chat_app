import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message.dart';
import 'package:chat_app/widgets/chatbubble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});
  static String id = 'ChatScreen';
  TextEditingController controller = TextEditingController();
  final scrollController = ScrollController();

  CollectionReference messages =
      FirebaseFirestore.instance.collection('messages');
  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;
    return StreamBuilder<QuerySnapshot>(
        stream: messages.orderBy(KtimeSending, descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List MessageList = [];
            for (int i = 0; i < snapshot.data!.docs.length; i++) {
              MessageList.add(Message.fromjson(snapshot.data!.docs[i]));
            }
            return Scaffold(
              appBar: AppBar(
                centerTitle: true,
                automaticallyImplyLeading: false,
                backgroundColor: Appcolors.kPrimaryColor,
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 70,
                      child: Image.asset(ScholarImage),
                    ),
                    Text(
                      'Chat',
                      style: TextStyle(color: Colors.white),
                    )
                  ],
                ),
              ),
              body: Column(children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: scrollController,
                    itemCount: MessageList.length,
                    itemBuilder: (context, index) {
                      if (MessageList[index].email == email) {
                        return ChatBubble(
                          message: MessageList[index],
                        );
                      } else {
                        return FriendChatBubble(
                          message: MessageList[index],
                        );
                      }
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: SizedBox(
                    height: 60,
                    child: TextField(
                      controller: controller,
                      onSubmitted: (data) {
                        messages.add({
                          Kmessage: data,
                          KtimeSending: DateTime.now(),
                          Kid: email
                        });
                        controller.clear();
                        scrollController.animateTo(0,
                            duration: Duration(milliseconds: 500),
                            curve: Curves.easeOut);
                      },
                      decoration: InputDecoration(
                          hintText: 'Enter the message',
                          suffixIcon: Icon(
                            Icons.send,
                            color: Appcolors.kPrimaryColor,
                          ),
                          hintStyle: TextStyle(color: Appcolors.kPrimaryColor),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide:
                                BorderSide(color: Appcolors.kPrimaryColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(color: Colors.blue))),
                    ),
                  ),
                )
              ]),
            );
          } else {
            return Text('Loading');
          }
        });
  }
}
