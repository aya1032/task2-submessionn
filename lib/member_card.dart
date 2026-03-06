import 'dart:io';
import 'package:image_picker/image_picker.dart';

import 'package:flutter/material.dart';

class MemberCard extends StatefulWidget {
  final String name;
  final String role;
  final List<String> skills;
  final String backgroundImage;
   final String defaultAvatar;
  const MemberCard({super.key, required this.name, required this.role, required this.skills, required this.backgroundImage, required this.defaultAvatar});

  @override
  State<MemberCard> createState() => _MemberCardState();
}

class _MemberCardState extends State<MemberCard> {
  File? image;
  Future<void> _pickImage()async{
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(picked != null){
      setState(() {
        image=File(picked.path);
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return 
      Card(
        elevation: 2,
        shape: BeveledRectangleBorder(borderRadius: BorderRadiusGeometry.circular(3)
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(image: AssetImage(widget.backgroundImage),
                fit:BoxFit.cover)
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: _pickImage,
                        child: CircleAvatar(
                          radius: 35,
                          backgroundColor: Colors.white,
                          backgroundImage: image != null? FileImage(image!): AssetImage(widget.defaultAvatar),
                        ),
                      ),
                       Positioned(child:Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white,width: 2),
                        ),
                       ) 
                       )
                    ],
                  ),
                  SizedBox(height: 10,),
                  Text(widget.name,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                  Text(widget.role,
                  style: const TextStyle(
                    color: Colors.black38
                  ),
                  ),
                  const Divider(),
                Wrap(
                   spacing: 8,       
        runSpacing: 6,    
        children: widget.skills.map((skill) => Chip(
      label: Text(
        skill,
        style: TextStyle(fontSize: 12, color: Colors.black87),
      ),
      backgroundColor: Colors.grey[200],
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
        )).toList(),
      ),
       
                  
               
                  
                ]
                  )
                  )
      
                ],
      
              ),
              );
    
        

        
      
    
  }
}