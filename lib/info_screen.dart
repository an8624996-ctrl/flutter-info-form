
import 'package:flutter/material.dart';

class InfoPage extends StatefulWidget {
  const InfoPage({super.key, required String title});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {

  final TextEditingController nameController=TextEditingController();
  final TextEditingController instituteController=TextEditingController();
  final TextEditingController idController=TextEditingController();
  final TextEditingController batchController=TextEditingController();

  String _submittedData=" ";

  void submitHandle(){

    setState(() {

      _submittedData=

      "Name : ${nameController.text}\n"
          "Institute : ${instituteController.text}\n"
          "ID : ${idController.text}\n"
          "Batch : ${batchController.text}"
      ;

    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey[100],

      appBar: AppBar(

        title: Text("Information ",style: TextStyle(color: Colors.redAccent,fontSize: 16,fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(

          decoration: BoxDecoration(

            gradient: LinearGradient(
              colors: [Colors.amberAccent,Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

      ),


      body: Padding(
        padding: EdgeInsets.all(13),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            TextFormField(

              controller: nameController,
              decoration: InputDecoration(

                labelText: "Name",
                border: OutlineInputBorder(),
              ),

              keyboardType: TextInputType.name,


            ),

            SizedBox(height: 10),

            TextFormField(

              controller: instituteController,
              decoration: InputDecoration(
                labelText: "Institute Name",
                border: OutlineInputBorder(),
              ),

              keyboardType: TextInputType.text,


            ),

            SizedBox(height: 10),

            TextFormField(

              controller: idController,
              decoration: InputDecoration(
                labelText: "ID Number",
                border: OutlineInputBorder(),
              ),

              keyboardType: TextInputType.number,


            ),

            SizedBox(height: 10),

            TextFormField(

              controller: batchController,
              decoration: InputDecoration(
                labelText: "Flutter Batch",
                border: OutlineInputBorder(),

              ),

              keyboardType: TextInputType.number,


            ),

            SizedBox(height: 15),

            Center(

              child: ElevatedButton(
                onPressed: submitHandle,

                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blueGrey,
                  textStyle: TextStyle(color: Colors.black,fontSize: 15,fontWeight: FontWeight.bold),
                  padding: EdgeInsets.symmetric(horizontal: 40,vertical: 20),


                ),
                child: const Text("Submit"),

              ),


            ),


            SizedBox(height: 20),

            if(_submittedData.isNotEmpty)

              Text(
                _submittedData,

                style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}