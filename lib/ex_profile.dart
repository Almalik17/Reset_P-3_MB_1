import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(
            padding: const  EdgeInsets.all(24.0),
            color: Colors.blueGrey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [const CircleAvatar(
                radius: 16.0,
                backgroundImage: NetworkImage("https://news.codashop.com/mm/valorant-omen-agent-guide/")
                ,
              )],
            ),
          ),
        )
      ),
    );
  }
}