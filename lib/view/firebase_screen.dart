import 'package:demo_a/view/update_data.dart';
import 'package:demo_a/view/user_data.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class FirebaseScreen extends StatefulWidget {
  const FirebaseScreen({super.key});

  @override
  State<FirebaseScreen> createState() => _FirebaseScreenState();
}

class _FirebaseScreenState extends State<FirebaseScreen> {

  String docID = "";
  bool isUpdate = false;

  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Firebase CRUD"),
      ),

      body: Padding(
        padding:  EdgeInsets.all(20),
        child: Column(
          children: [

            // Textfield
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search User",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value){
                setState(() {});
              },

            ),

            SizedBox(height: 15,),

            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("users")
                    .orderBy("name")
                    .startAt([searchController.text])
                    .endAt([searchController.text + '\uf8ff'])
                    .snapshots(),

                builder: (context, snapshot){

                  // lOADING
                  if(snapshot.connectionState == ConnectionState.waiting){
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  //  NO DATA
                  if(!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Text("No User Found"),
                    );
                  }

                  //  SHOW DATA
                  var users = snapshot.data!.docs;

                  return ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index){
                        var user = users[index];

                        return Card(
                          child: ListTile(
                            title: Text(user['name'],
                              maxLines: 1, overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500,),
                            ),

                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                SizedBox(height: 5),

                                // Email
                                Text(
                                  "Email : ${user['email'] ?? ""}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700,),
                                ),
                                SizedBox(height: 3),

                                // Phone
                                Text(
                                  "Phone : ${user['phone'] ?? ""}",
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700,),
                                ),
                                SizedBox(height: 3),

                                // Address
                                Text(
                                  "Address : ${user['address'] ?? ""}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700,),
                                ),
                                SizedBox(height: 3),

                                // Age
                                Text(
                                  "Age : ${user['age'] ?? ""}",
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700,),
                                ),
                              ],
                            ),

                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                // Update
                                IconButton(
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateData(

                                      docId: user.id,
                                      name: user['name'],
                                      email: user['email'],
                                      phone: user['phone'],
                                      address: user['address'],
                                      age: user['age'],
                                    ))
                                    );
                                    // TextEditingController updateController =  TextEditingController(text: user['name']);
                                    // showDialog(
                                    //     context: context,
                                    //     builder: (context){
                                    //       return AlertDialog(
                                    //         title: Center(
                                    //           child: Text("Update user", style: TextStyle(fontSize: 15),),
                                    //         ),
                                    //
                                    //         content: TextField(
                                    //           controller: updateController,
                                    //           decoration: InputDecoration(
                                    //             hintText: "Enter New Name",
                                    //             border: OutlineInputBorder(),
                                    //           ),
                                    //         ),
                                    //
                                    //         actions: [
                                    //
                                    //           Row(
                                    //             mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    //             children: [
                                    //               // Cancel Button
                                    //               ElevatedButton(
                                    //                 style: ElevatedButton.styleFrom(
                                    //                   backgroundColor: Colors.red,
                                    //                   foregroundColor: Colors.white,
                                    //                   shape: RoundedRectangleBorder(
                                    //                     borderRadius: BorderRadius.circular(10),
                                    //                   ),
                                    //                 ),
                                    //                 onPressed: (){
                                    //                   Navigator.pop(context);
                                    //                 },
                                    //
                                    //                 child: Text("Cancel", style: TextStyle(fontSize: 13, ),),
                                    //               ),
                                    //
                                    //               // Update Button
                                    //               ElevatedButton(
                                    //                 style: ElevatedButton.styleFrom(
                                    //                   backgroundColor: Colors.green,
                                    //                   foregroundColor: Colors.white,
                                    //                   shape: RoundedRectangleBorder(
                                    //                     borderRadius: BorderRadius.circular(10),
                                    //                   ),
                                    //                 ),
                                    //
                                    //                 onPressed: () async {
                                    //
                                    //                   // EMPTY CHECK
                                    //                   if(updateController.text.trim().isEmpty){
                                    //
                                    //                     ScaffoldMessenger.of(context).showSnackBar(
                                    //                       SnackBar(
                                    //                         content: Text("Please Enter Name"),
                                    //                       ),
                                    //                     );
                                    //
                                    //                     return;
                                    //                   }
                                    //
                                    //                   await FirebaseFirestore.instance
                                    //                       .collection("users")
                                    //                       .doc(user.id)
                                    //                       .update({
                                    //                     "name": updateController.text,
                                    //                   });
                                    //
                                    //                   Navigator.pop(context);
                                    //
                                    //                   ScaffoldMessenger.of(context).showSnackBar(
                                    //                     SnackBar(
                                    //                       content: Text("User Updated"),
                                    //                     ),
                                    //                   );
                                    //                 },
                                    //
                                    //                 child: Text("Update",style: TextStyle(fontSize: 13,),
                                    //                 ),
                                    //               ),
                                    //             ],
                                    //           )
                                    //
                                    //
                                    //         ],
                                    //       );
                                    //     }
                                    // );
                                  },

                                  icon: Icon(Icons.edit, color: Colors.blue,),
                                ),

                                // Delete
                                IconButton(

                                  onPressed: () {

                                    showDialog(
                                      context: context,

                                      builder: (context){
                                        return AlertDialog(

                                          title: Center(
                                            child: Text("Delete User", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,),
                                            ),
                                          ),

                                          content: Text("Are you sure you want to delete this user?", textAlign: TextAlign.center,),

                                          actions: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                                              children: [

                                                // Cancel Button
                                                ElevatedButton(

                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.grey,
                                                    foregroundColor: Colors.white,

                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                  ),

                                                  onPressed: (){
                                                    Navigator.pop(context);
                                                  },
                                                  child: Text("No"),
                                                ),

                                                // Delete Button
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.red.shade400,
                                                    foregroundColor: Colors.white,

                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                  ),

                                                  onPressed: () async {

                                                    await FirebaseFirestore.instance
                                                        .collection("users")
                                                        .doc(user.id)
                                                        .delete();

                                                    Navigator.pop(context);

                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                                        content: Text("User Deleted"),
                                                      ),
                                                    );
                                                  },

                                                  child: Text("Yes"),
                                                ),
                                              ],
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },

                                  icon: Icon(Icons.delete, color: Colors.red,),
                                ),
                              ],
                            ),

                          ),
                        );
                      }
                  );
                },
              ),
            ),

            // Add Button
            Align(
              alignment: Alignment.bottomRight,
              child:  FloatingActionButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> UserData()),
                  );
                },
                child: Icon(Icons.add),
              ),
            )

          ],
        ),
      ),

    );
  }
}