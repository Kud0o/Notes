import 'dart:ui';

import 'package:albenaa_almanhagy/Component.dart';
import 'package:albenaa_almanhagy/widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:permission_handler/permission_handler.dart';

import 'StorageManagement.dart';
import 'pdf_form.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    const MaterialColor kPrimaryColor = const MaterialColor(
      0xFF0040ff,
      const <int, Color>{
        50: const Color(0xFF0040ff),
        100: const Color(0xFF0040ff),
        200: const Color(0xFF0040ff),
        300: const Color(0xFF0040ff),
        400: const Color(0xFF0040ff),
        500: const Color(0xFF0040ff),
        600: const Color(0xFF0040ff),
        700: const Color(0xFF0040ff),
        800: const Color(0xFF0040ff),
        900: const Color(0xFF0040ff),
      },
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes',
      theme: ThemeData(
        primarySwatch: kPrimaryColor,
        secondaryHeaderColor: Colors.white,
        fontFamily: 'DUBAI',
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({
    Key key,
  }) : super(key: key) {}
  //List<Section_>Aqsam;
  List<Section_> Aqsam;
  TextEditingController Addional = TextEditingController();
  TextEditingController MyHeader = TextEditingController();
  bool IsEnglish = true;
  int SelectedLayout = 0;
  TextDirection MYTD = TextDirection.ltr;
  TextAlign MYTA = TextAlign.left;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Future<void> parseData() async {
    Map<String, dynamic> D = await Get_Data();
    Map<String, List<String>> Data = {};
    D.keys.forEach((key) {
      List<String> d = [];
      (D[key]).forEach((e) {
        d.add(e.toString());
      });
      Data[key] = d;
    });
    //print(Data.toString());
    //print(Data.keys.toString());
    if (widget.Aqsam == null) {
      setState(() {
        widget.Aqsam = [];
        Data.keys.forEach((key) {
          widget.Aqsam.add(Section_(Name: key, Foaed: Data[key]));
        });
      });
    }
    print(widget.Aqsam.toString());
  }

  void SaveData() async {
    Map<String, List<String>> save = {};
    widget.Aqsam.forEach((Section) {
      save[Section.Name] = Section.Foaed;
    });
    UpdateContent(save);
  }

  bool IsEnglish(String S) {
    if (S.length < 1) return true;
    if ('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'.contains(S[0]))
      return true;
    else
      return false;
  }

/*
  @override
  void initState(){
    super.initState();
   // parseData();
  }
*/
  Future<void> _AddSectionDialog({String s}) async {
    bool New;

    TextEditingController section_Name = new TextEditingController();
    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            widget.IsEnglish ? 'Add a New Section' : 'أضف قسمًا جديدًا',
            textDirection: widget.MYTD,
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                //Text('This is a demo alert dialog.'),
                TextFormField(
                  textDirection: widget.MYTD,
                  textAlign: widget.MYTA,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.deepPurple)),
                    labelStyle: Theme.of(context).textTheme.subtitle2,
                    labelText: widget.IsEnglish ? 'Subtitle' : 'العنوان الفرعي',
                  ),
                  controller: section_Name,
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(widget.IsEnglish ? 'Add' : 'إضافة'),
              onPressed: () {
                New = true;
                widget.Aqsam.forEach((element) {
                  if (element.Name == section_Name.text) {
                    New = false;
                  }
                });
                if (New) {
                  if (section_Name.text != '')
                    setState(() {
                      widget.Aqsam.add(
                          Section_(Name: section_Name.text, Foaed: []));
                      SaveData();
                    });
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    widget.MYTD = (widget.IsEnglish) ? TextDirection.ltr : TextDirection.rtl;
    widget.MYTA = (widget.IsEnglish) ? TextAlign.left : TextAlign.right;
    if (widget.Aqsam == null) parseData();

    print(widget.Aqsam.toString());

    print('Build Start:' + widget.Aqsam.toString());

    removeSection(int index) {
      setState(() {
        widget.Aqsam.removeAt(index);
        SaveData();
      });
    }

    removeFeadah(int Sectionindex, int faedahindex) {
      setState(() {
        widget.Aqsam[Sectionindex].Foaed.removeAt(faedahindex);
        SaveData();
      });
    }

    addFeadah(int Sectionindex, String faedah) {
      setState(() {
        widget.Aqsam[Sectionindex].Foaed.add(faedah);
        SaveData();
      });
    }

    renameSection(int Sectionindex, String SectionName) {
      setState(() {
        widget.Aqsam[Sectionindex].Name = SectionName;
        SaveData();
      });
    }

    modifyFaedah(int Sectionindex, int FaedahIndex, String NewFaedah) {
      setState(() {
        widget.Aqsam[Sectionindex].Foaed[FaedahIndex] = NewFaedah;
        SaveData();
      });
    }

    void _updateswap(int Old, int New) {
      int NEW = New;
      int OLD = Old;
      if (NEW > OLD) {
        NEW -= 1;
      }

      setState(() {
        final Section_ item = widget.Aqsam.removeAt(OLD);
        widget.Aqsam.insert(NEW, item);
      });

//SaveData();
    }

    Future<bool> _requestPermission(Permission permission) async {
      bool b = await permission.shouldShowRequestRationale;
      if (await permission.isGranted) {
        return true;
      } else {
        var result = await permission.request();
        if (result == PermissionStatus.granted) {
          return true;
        }
      }
      return false;
    }

    Size size = MediaQuery.of(context).size;
    double width = size.width;
    double height = size.height;
    double text_size = width / 19;
    List<Widget> Layouts = [
      SafeArea(
        child: (widget.Aqsam == null)
            ? Center(child: CircularProgressIndicator())
            : new ReorderableListView(
                //.builder(itemCount: widget.Aqsam.length,
                children: [
                  for (int index = 0; index < widget.Aqsam.length; index++)
                    Section(
                      IsEnglish: widget.IsEnglish,
                      key: UniqueKey(),
                      Content: widget.Aqsam[index],
                      DeleteQesm: () => removeSection(index),
                      RenameQesm: (String Name) => renameSection(index, Name),
                      AddFaedah: (
                        String Faedah,
                      ) =>
                          addFeadah(index, Faedah),
                      ModifyFaedah: (int FaedahIndex, String NewFaydah) =>
                          modifyFaedah(index, FaedahIndex, NewFaydah),
                      DeleteFaedah: (int FaedahIndex) =>
                          removeFeadah(index, FaedahIndex),
                    )
                ],
                scrollDirection: Axis.vertical,

                onReorder: (int Old, int New) {
                  _updateswap(Old, New);
                  SaveData();
                },
              ),
      ),
      //---------------------------------------------------------------------------------------------------
      SafeArea(
        child: SingleChildScrollView(
          child: Column(
            textDirection: widget.MYTD,
            children: [
              Container(
                /*width: MediaQuery.of(context).size.width*2/3,*/ padding:
                    EdgeInsets.all(10),
                height: text_size * 3.5,
                child: TextFormField(
                  controller: widget.MyHeader,
                  /*autofocus: true,*/ style:
                      TextStyle(fontSize: text_size * 4 / 5),
                  textDirection: widget.MYTD,
                  textAlign: widget.MYTA, //minLines: 1,maxLines: 20,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green[400]),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(text_size * 3),
                          bottomRight: Radius.circular(text_size * 3),
                          topLeft: Radius.circular(text_size * 3)),
                    ),
                    labelText: widget.IsEnglish ? 'Header' : 'العنوان',
                  ),
                ),
              ),
              Text(
                widget.IsEnglish
                    ? 'Select Items to print'
                    : 'حدد الأقسام المراد طباعتها',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: text_size),
                textDirection: widget.MYTD,
              ),
              for (int i = 0;
                  widget.Aqsam != null && i < widget.Aqsam.length;
                  i++)
                CheckboxListTile(
                  value: widget.Aqsam[i].selected,
                  dense: false,
                  onChanged: (val) {
                    setState(() {
                      widget.Aqsam[i].selected = val;
                    });
                  },
                  title: Text(
                    widget.Aqsam[i].Name,
                    style: TextStyle(fontSize: text_size * 4 / 5),
                    textDirection: IsEnglish(widget.Aqsam[i].Name)
                        ? TextDirection.ltr
                        : TextDirection.rtl,
                    textAlign: IsEnglish(widget.Aqsam[i].Name)
                        ? TextAlign.left
                        : TextAlign.right,
                  ),
                ),
              Container(
                /*width: MediaQuery.of(context).size.width*2/3,*/ padding:
                    EdgeInsets.all(10),
                height: text_size * 3.5,
                child: TextFormField(
                  controller: widget.Addional,
                  /*autofocus: true,*/ style:
                      TextStyle(fontSize: text_size * 4 / 5),
                  textDirection: widget.MYTD,
                  textAlign: widget.MYTA,
                  minLines: 1,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green[400]),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(text_size * 3),
                          bottomRight: Radius.circular(text_size * 3),
                          topLeft: Radius.circular(text_size * 3)),
                    ),
                    labelText:
                        widget.IsEnglish ? 'Additional Content' : 'محتوي إضافي',
                  ),
                ),
              ),
              OutlinedButton(
                child: Text(
                  widget.IsEnglish ? 'Convert to PDF' : 'تحويل لمستند ',
                  style: TextStyle(
                      fontSize: text_size * 4 / 5, color: Colors.black),
                ),
                onPressed: () async {
                  List<Section_> toPrint = [];
                  widget.Aqsam.forEach((Section) {
                    if (Section.selected) toPrint.add(Section);
                  });
                  if (await _requestPermission(Permission.storage)) {
                    String SaveDirectory =
                        await getSaveDirectory(widget.IsEnglish, context);
                    generateDocument(
                        user_Header: widget.MyHeader.text,
                        save_directory: SaveDirectory,
                        Content: toPrint,
                        AddionalContent: widget.Addional.text == null
                            ? ''
                            : widget.Addional.text);
                  }
                },
              ),
            ],
          ),
        ),
      ),
      //-----------------------------------------------------------------------------------------------------
    ];
    return Scaffold(
      appBar: AppBar(
        title: Align(
          alignment: Alignment.center,
          child: Text(
            widget.SelectedLayout == 0
                ? widget.IsEnglish
                    ? 'Content'
                    : 'المحتوي'
                : widget.SelectedLayout == 1
                    ? widget.IsEnglish
                        ? 'Printing'
                        : 'الطباعة'
                    : 'Error',
            style: TextStyle(color: Colors.white),
          ),
        ),
        backgroundColor: Color(0xFF000080),
      ),
      body: Layouts.elementAt(widget.SelectedLayout)
      // ignore: deprecated_member_use
      ,
      drawer: Drawer(
        child: Scaffold(
            appBar: AppBar(
              title: Align(
                  /*alignment: Alignment.centerRight,*/ child: Text(
                widget.IsEnglish ? 'Settings' : 'الإعدادات',
                textDirection: widget.MYTD,
                textAlign: widget.MYTA,
              )),
              backgroundColor: Color(0xFF000080),
            ),
            body: ListView(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Switch(
                      value: widget.IsEnglish,
                      onChanged: (choice) {
                        setState(() {
                          widget.IsEnglish = choice;
                        });
                      },
                    ),
                    Text(
                      widget.IsEnglish ? 'English' : 'عربي',
                      style: TextStyle(fontSize: text_size * 1.3),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: RichText(
                      textDirection: widget.IsEnglish
                          ? TextDirection.ltr
                          : TextDirection.rtl,
                      text: TextSpan(
                          text: widget.IsEnglish
                              ? '\nNotes for properly printing:\n'
                              : '\nملاحظات لطباعة سليمة:\n',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.black),
                          children: [
                            TextSpan(
                                text: widget.IsEnglish
                                    ? '''\nEach Statement you write all it's words must be in one language and make app settings language the same as you write in'''
                                    : '\nكل جملة يجب أن تكتب كلماتها بنفس اللغة و أن تكون بنفس لغة إعدادات التطبيق',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.normal))
                          ])),
                )
              ],
            )),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: widget.SelectedLayout,
        onTap: (index) {
          setState(() {
            widget.SelectedLayout = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: widget.IsEnglish ? 'Write' : 'كتابة',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.print),
            label: widget.IsEnglish ? 'Print' : 'طباعة',
          )
        ],
      ),

      floatingActionButton: (widget.SelectedLayout == 0)
          ? FloatingActionButton(
              backgroundColor: Color(0xFF000099),
              onPressed: () {
                _AddSectionDialog();
                print(widget.Aqsam.toString());
              },
              tooltip: widget.IsEnglish ? 'Add a Section' : 'أضف قسما',
              child: Icon(Icons.article_outlined),
            )
          : null, // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
