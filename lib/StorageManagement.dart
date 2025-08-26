import 'dart:io';
import 'dart:io' as io;
import 'package:flutter/services.dart';
import 'Component.dart';
import 'dart:convert';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:filesystem_picker/filesystem_picker.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

Future<Map<String,dynamic>> Get_Data()
async {
  await setUpAll();
  if( (await _localFile).existsSync() == false )
    {
      writeContent({});
      print('D '+ (await readContent()).toString());
    }
  print('D: '+ (await readContent()).toString());
  return await readContent();

  /*
  await initPlatformState();
  print(storageInfo.length);
  print(storageInfo[0].appFilesDir+ "/" + FileName);
  if(await File(storageInfo[0].appFilesDir+ "/" + FileName).exists() ==0)
  {
    createFile({"ttt":["gg","tt"]},storageInfo[0].appFilesDir , FileName);
  }
  print('SToorage '+await File(storageInfo[0].appFilesDir + "/" + FileName).readAsString());
  return json.decode(await File(storageInfo[0].appFilesDir + "/" + FileName).readAsString());
*/
}
Future<String> get _localPath async {
  //final directory = await getApplicationDocumentsDirectory();
  final directory = (await getExternalStorageDirectory(/*type: StorageDirectory.documents*/));
  /*String P ='';
  print('OLD PATH::: '+directory.path);

  List<String> parts = directory.path.split('/');
  for(int i=0;i<parts.length;i++) {
    if(parts[i]=='com.example.albenaa_almanhagy')
      {P+='com.example.albenaa_almanhagy';break;}
    else{
      P+=parts[i];P+='/';
    }
  }

  P+='/files';
  await Directory(P).create(recursive: true);
  Directory directory_=  Directory(P);
  if (!await directory_.exists()) {
    await directory_.create(recursive: true);
  }
print('PATH::: '+P);
  return P;*/
  print('OLD PATH::: '+directory.path);
  return directory.path;
}
Future<String> getSaveDirectory(bool IsEnglish,BuildContext context)
async{
  String path = await FilesystemPicker.open(
    title:IsEnglish?'Choose a Folder':'اختر مجلدًا ',
    context: context,
    rootDirectory: Directory('/storage/emulated/0/'/*'/storage/emulated/0/'*/),//await getApplicationDocumentsDirectory(),
    fsType: FilesystemType.folder,
    pickText:IsEnglish?'Save Here':'إحفظ المستند هنا',
    folderIconColor: Colors.blue//Colors.lightGreen,
  );
  return path;
}
Future<String>project_path ()async
{
  //Directory appDocDir = await getExternalStorageDirectory();
  //return await appDocDir.path;
  /*String path ='/storage/emulated/0/البناء المنهجي';
if(! await Directory(path).exists())
  await Directory(path).create(recursive: true);
  return '/storage/emulated/0/البناء المنهجي';
  */
  return _localPath;

}
Future<File> get _localFile async {
  final path = await _localPath;
  return File('$path/Data.json');
}
Future<File> writeContent(Map<String,List<String>> Content) async {

  final file = await _localFile;
  // Write the file
  return file.writeAsString(jsonEncode(Content));
}
Future<File> UpdateContent(Map<String,List<String>> Content) async {
  File file = await _localFile;
file.deleteSync();
  file = await _localFile;
  // Write the file

  return file.writeAsString(jsonEncode(Content));
}
Future<Map<String,dynamic>> readContent() async {
  try {
    final file = await _localFile;

    // Read the file.
    String contents = await file.readAsString();

    return jsonDecode(contents);
  } catch (e) {print('EXXX : '+e.toString());
    // If encountering an error, return 0.
    return null;
  }
}
setUpAll()async {
// Create a temporary directory.
/*
final directory = await Directory.systemTemp.createTemp();

// Mock out the MethodChannel for the path_provider plugin.
const MethodChannel('plugins.flutter.io/path_provider')
.setMockMethodCallHandler((MethodCall methodCall) async {
// If you're getting the apps documents directory, return the path to the
// temp directory on the test environment instead.
if (methodCall.method == 'getApplicationDocumentsDirectory') {
return directory.path;
}
return null;
});*/

}

/*

Future<void> initPlatformState() async {
  // Platform messages may fail, so we use a try/catch PlatformException.
  try {
    List<StorageInfo>  storageInfo_ = await PathProviderEx.getStorageInfo();
    storageInfo = storageInfo_;

  } on PlatformException {print('''Error can't get directory.''');}

}

void createFile(Map<String, dynamic> content,String path, String fileName)async {

  print("Creating file!");
  File file =  File(path + "/" + fileName);
  await  file.writeAsString(json.encode(content));

}

UpdateData(Map<String,dynamic> Content)
{
  createFile(Content,storageInfo[0].appFilesDir , FileName);
}

*/