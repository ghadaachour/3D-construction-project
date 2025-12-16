import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'src/pages/splash_page.dart';
import 'src/pages/auth_choice_page.dart';
import 'src/pages/login_page.dart';
import 'src/pages/register_page.dart';
import 'src/pages/upload_page.dart';

void main() {
  runApp(ThreeDApp());
}

class ThreeDApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '3D Object Builder',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashPage(),
        '/authChoice': (context) => AuthChoicePage(),
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),
        '/upload': (context) => UploadPhotosPage(),
      },
    );
  }
}

class UploadPhotosPage extends StatefulWidget {
  @override
  _UploadPhotosPageState createState() => _UploadPhotosPageState();
}

class _UploadPhotosPageState extends State<UploadPhotosPage> {
  List<File> selectedFiles = [];

  // Sélectionner des photos
  Future<void> pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.image,
    );

    if (result != null) {
      setState(() {
        selectedFiles = result.paths.map((path) => File(path!)).toList();
      });
    }
  }

  // Envoyer les photos au backend
  Future<void> uploadFiles() async {
    if (selectedFiles.isEmpty) return;

    var uri = Uri.parse("http://10.0.2.2:8000/upload_images/"); // Adresse de l'API backend
    var request = http.MultipartRequest('POST', uri);

    for (var file in selectedFiles) {
      request.files.add(await http.MultipartFile.fromPath('files', file.path));
    }

    var response = await request.send();

    if (response.statusCode == 200) {
      // Affiche un message ou une page de confirmation si tout se passe bien
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Succès'),
            content: Text('Les photos ont été envoyées avec succès !'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    } else {
      // Si une erreur se produit, affiche une erreur
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Erreur'),
            content: Text('Une erreur est survenue lors de l\'envoi des photos.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Télécharger des photos'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: pickFiles,
              child: Text('Sélectionner des photos'),
            ),
            SizedBox(height: 20),
            selectedFiles.isNotEmpty
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Photos sélectionnées:'),
                SizedBox(height: 10),
                ...selectedFiles.map((file) {
                  return Text(file.path.split('/').last);
                }).toList(),
              ],
            )
                : Text('Aucune photo sélectionnée'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: uploadFiles,
              child: Text('Envoyer au backend'),
            ),
          ],
        ),
      ),
    );
  }
}
