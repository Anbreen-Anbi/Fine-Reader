// ignore_for_file: use_build_context_synchronously

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'recognition_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late XFile? pickImage;
  late String resultText;

  @override
  void initState() {
    pickImage = null;
    resultText = '';
    super.initState();
  }

  Future<void> getImage(ImageSource imgSource) async {
    try {
      pickImage = (await ImagePicker().pickImage(source: imgSource))!;
    } catch (e) {
      if (kDebugMode) print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text(
          'Fine Reader',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        centerTitle: true,
        elevation: 24,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.amber,
        onPressed: () async {
          showModalBottomSheet(
            context: context,
            useSafeArea: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.0),
                topRight: Radius.circular(24.0),
              ),
            ),
            builder: (BuildContext context) {
              final items = ['Camera', 'Gallery'];

              return ListView.builder(
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder: (BuildContext context, int index) {
                  return ListTile(
                    leading: Icon(
                      index == 0
                          ? Icons.camera_alt_outlined
                          : Icons.photo_library_outlined,
                    ),
                    title: Text(items[index]),
                    onTap: () async {
                      await getImage(
                        index == 0 ? ImageSource.camera : ImageSource.gallery,
                      ).then(
                        (value) async {
                          resultText = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  RecognitionPage(xFile: pickImage!),
                            ),
                          );
                        },
                      );
                      Navigator.pop(context);
                      setState(() {});
                    },
                  );
                },
              );
            },
          );
        },
        label: const Text('Add image',style:TextStyle(color:Colors.white)),
        icon: const Icon(Icons.add_outlined,color: Colors.white,),
      ),
      body: 
      
      pickImage == null? Container(height:600,alignment: Alignment.center,child:const Text(
           'No image found.\nYou can select an image by clicking the button'
            ,textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16
          ),
        ),
      ):
      
      SingleChildScrollView(child:Padding(padding: const EdgeInsets.only(top:30),child:
      Column(children: [
      const Text(
          'Result scan',textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold,
             fontSize: 22,
             color: Colors.black,
             
          ),
        ),
        const SizedBox(height:10),
        Text(
          resultText,textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.w400,
             fontSize: 16
          ),
        ),])))
     ,
    );
  }
}