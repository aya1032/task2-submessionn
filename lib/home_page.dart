import 'package:cat_task_2/member_card.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Team Profile App')),
      ),
      body: Column(
  children: [
    Container(
      width: double.infinity,
      height: 130,
      child: Center(
        child: Column(
          children: [
            Image.asset('images/logo.png', width: 100, height: 100),
            Text('INNOVATION LAB'),
          ],
        ),
      ),
    ),
    SizedBox(height: 10,),
    Expanded(child: GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
       childAspectRatio: 0.8,
      padding: EdgeInsets.symmetric(horizontal: 4),
      children: const[
        MemberCard(name: 'Alex Johnson',
         role: 'Flutter Dev',
          skills: ["Flutter", "Dart"], 
          backgroundImage: 'images/image.png',
           defaultAvatar: 'images/person1.png'),
             MemberCard(name: 'Wael Chen',
         role: 'Ui Designer',
          skills: ["Figma", "Tailw"], 
          backgroundImage: 'images/image.png',
           defaultAvatar: 'images/person2.png'),
             MemberCard(name: 'Mike Ross',
         role: 'Backend Dev',
          skills: ["Node.Js", "Go"], 
          backgroundImage: 'images/image.png',
           defaultAvatar: 'images/person3.png'),
             MemberCard(name: 'Emma Wilson',
         role: 'Product Manager',
          skills: ["Agile", "Scrum"], 
          backgroundImage: 'images/image.png',
           defaultAvatar: 'images/person4.png'),

      ],
      
      )
         
      )
  ]
    ),
    
      
  
      );
      
      
    
  }
}