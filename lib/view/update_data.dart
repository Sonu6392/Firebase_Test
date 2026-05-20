import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UpdateData extends StatefulWidget {

  final String docId;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String age;

  const UpdateData({
    super.key,

    required this.docId,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.age,
  });

  @override
  State<UpdateData> createState() => _UpdateDataState();
}

class _UpdateDataState extends State<UpdateData> {

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController ageController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // OLD DATA SHOW
    nameController.text = widget.name;
    emailController.text = widget.email;
    phoneController.text = widget.phone;
    addressController.text = widget.address;
    ageController.text = widget.age;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Update User"),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Column(
            children: [

              // NAME
              TextField(
                controller: nameController,

                decoration: InputDecoration(
                  labelText: "Name",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // EMAIL
              TextField(
                controller: emailController,

                decoration: InputDecoration(
                  labelText: "Email",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // PHONE
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  labelText: "Phone Number",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // ADDRESS
              TextField(
                controller: addressController,

                decoration: InputDecoration(
                  labelText: "Address",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // AGE
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,

                decoration: InputDecoration(
                  labelText: "Age",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 30),

              // UPDATE BUTTON
              ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,

                  padding: EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                onPressed: () async {

                  // NAME VALIDATION
                  if(nameController.text.trim().isEmpty){

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please Enter Name"),
                      ),
                    );

                    return;
                  }

                  // EMAIL VALIDATION
                  if(emailController.text.trim().isEmpty ||
                      !emailController.text.contains("@")){

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Please Enter Valid Email"),
                      ),
                    );

                    return;
                  }

                  // PHONE VALIDATION
                  if(phoneController.text.length != 10){

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Phone Number Must Be 10 Digits"),
                      ),
                    );

                    return;
                  }

                  // UPDATE FIREBASE
                  await FirebaseFirestore.instance
                      .collection("users")
                      .doc(widget.docId)
                      .update({
                    "name": nameController.text,
                    "email": emailController.text,
                    "phone": phoneController.text,
                    "address": addressController.text,
                    "age": ageController.text,
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("User Updated"),
                    ),
                  );
                  Navigator.pop(context);
                },

                child: Text("Update User", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600,),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}