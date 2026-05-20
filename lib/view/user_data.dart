import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserData extends StatefulWidget {
  const UserData({super.key});

  @override
  State<UserData> createState() => _UserDataState();
}

class _UserDataState extends State<UserData> {

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController ageController = TextEditingController();

  addUser() async {
    await FirebaseFirestore.instance
        .collection("users")
        .add({
      "name": nameController.text,
      "email": emailController.text,
      "phone": phoneController.text,
      "address": addressController.text,
      "age": ageController.text,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("User Added"),
      ),
    );
    // nameController.clear();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
          title: Center(
            child: Text("User Credentials"),
          ),
        ),

        body: SingleChildScrollView(
          child:  Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              children: [
                //   TextField
                TextField(
                  controller: nameController,

                  decoration: InputDecoration(

                    label: RichText(
                      text: TextSpan(
                        text: "Name ",
                        style: TextStyle(color: Colors.black, fontSize: 16,),
                        children: [
                          TextSpan(text: "*", style: TextStyle(color: Colors.red, fontSize: 18,),
                          ),
                        ],
                      ),
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),

                      borderSide: BorderSide(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Email
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(

                    label: RichText(
                      text: TextSpan(
                        text: "Email ",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),

                        children: [
                          TextSpan(
                            text: "*",
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5,),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Phone
                TextField(
                  controller: phoneController,
                  maxLength: 10,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    counterText: "",
                    label: RichText(
                      text: TextSpan(text: "Phone Number ", style: TextStyle(color: Colors.black, fontSize: 16,
                      ),
                        children: [
                          TextSpan(text: "*", style: TextStyle(color: Colors.red, fontSize: 18,),
                          ),
                        ],
                      ),
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5,),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Address
                TextField(
                  controller: addressController,
                  decoration: InputDecoration(
                    hintText: "Enter Address",

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5,),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Age
                TextField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Enter Age",

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5,),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14,),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: () {

                    // NAME
                    if(nameController.text.trim().isEmpty){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please Enter Name"),
                        ),
                      );
                      return;
                    }

                    // EMAIL
                    if(emailController.text.trim().isEmpty || !emailController.text.contains("@")){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please Enter Valid Email"),
                        ),
                      );
                      return;
                    }

                    // PHONE
                    if(phoneController.text.length != 10){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Phone Number Must Be 10 Digits"),
                        ),
                      );
                      return;
                    }

                    // FIREBASE SAVE
                    addUser();
                  },

                  child: Text("Continue", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,),
                  ),
                ),

              ],
            ),
          ),
        )
    );
  }
}
