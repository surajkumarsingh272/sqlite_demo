import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:sqfliter_demo/provider.dart';

class ScreenData extends StatelessWidget {
  const ScreenData({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProviderClass>(context,listen: false);
    return SafeArea(child: Scaffold(
      body: Padding(
        padding:  EdgeInsets.all(15.0),
        child: ListView(
          children: [
            Center(
              child: GestureDetector(
                onTap: () {
                  provider.picImages();
                },
                child: Consumer<ProviderClass>(
                  builder: (context, value, child) {
                    return ClipRRect(borderRadius: BorderRadius.circular(60),
                      child: value.selectImages != null ? Image.file(File(value.selectImages!.path),width: 100, height: 100, fit: BoxFit.cover,)
                          : Container(width: 100,   height: 100, color: Colors.grey[300],
                          child: Icon( Icons.person, size: 50,color: Colors.grey[700],)),
                    );
                  },
                ),
              ),
            ),

            TextField(controller: provider.nameController, decoration: InputDecoration(hintText: "Enter name",border: OutlineInputBorder()),),
            SizedBox(height: 15,),
            TextField(controller: provider.emailController, decoration: InputDecoration(hintText: "Enter email",border: OutlineInputBorder())),
            SizedBox(height: 30,),

            ElevatedButton(onPressed: () {
              if(provider.nameController.text.isEmpty ||  provider.emailController.text.trim().isEmpty ||  provider.selectImages == null){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Please fill all fields and select an image"), backgroundColor: Colors.red,
                  ),
                );
                return;
              }
              else{
                provider.insertData();
              }
             },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  maximumSize: Size(double.infinity, 45),
                ),
                child: Text("Insert data", style: TextStyle(color: Colors.white),)),

            SizedBox(height: 20),

            SizedBox(
              height: 400,
              child: Consumer<ProviderClass>(builder: (context, value, child) {
                if (value.students.isEmpty) {
                  return Text(" list is empty");
                }

                return ListView.builder(
                  itemCount: value.students.length,
                  itemBuilder: (context, index) {
                    var student = value.students[index];
                    return ListTile(
                      title: Text("Name ${student["name"]}"),
                      subtitle: Text("Email ${student["email"]}"),

                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: student["image"] != null ? Image.file(File(student["image"]), width: 50, height: 50, fit: BoxFit.cover) : Icon(Icons.person, size: 50),
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(onPressed: () {
                            showDialog(context: context, builder: (context) {
                              provider.nameController.text =  "${student["name"]}";
                              provider.emailController.text ="${student["email"]}";
                              provider.selectImages = XFile(student["image"]);

                              // Future.delayed(Duration.zero, () {
                              //   provider.nameController.text = student["name"];
                              //   provider.emailController.text = student["email"];
                              //   provider.selectImages = XFile(student["image"]);
                              // });


                              return AlertDialog(
                                title: Text("Update student data"),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        provider.picImages();
                                      },
                                      child: Consumer<ProviderClass>(
                                        builder: (context, value, child) {
                                          return ClipRRect(
                                            borderRadius: BorderRadius.circular(60),
                                            child: Image.file(File(value.selectImages?.path ?? student["image"] ?? ""), width: 50,height: 50, fit: BoxFit.cover,
                                              errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: 50),
                                            ));
                                        },
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    TextField(controller: provider.nameController, decoration: InputDecoration( hintText: "Enter name"),),
                                    TextField( controller: provider.emailController,  decoration: InputDecoration(   hintText: "Enter email"),)
                                  ],
                                ),
                                actions: [
                                  ElevatedButton(onPressed: () {
                                    Navigator.pop(context);
                                  }, child: Text("Cancel")),

                                  ElevatedButton(onPressed: () {
                                    provider.updateStudent(student["id"]);
                                    Navigator.pop(context);
                                  }, child: Text("Save"))
                                ],
                              );
                            },);
                          }, icon: Icon(Icons.edit)),

                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              provider.deleteStudent(student["id"]);
                            },
                          ),
                        ],
                      ),
                    );
                  },);
              },),
            )
          ],
        ),
      ),
    ));
  }
}