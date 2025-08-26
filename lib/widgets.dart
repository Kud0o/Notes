import 'package:albenaa_almanhagy/Component.dart';
import 'package:flutter/material.dart';

bool IsEnglish(String S) {
  if (S.length < 1) return true;
  if ('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'.contains(S[0]))
    return true;
  else
    return false;
}

class Section extends StatefulWidget {
  bool IsEnglish;
  Section_ Content;
  final VoidCallback DeleteQesm;
  final Function(String S) RenameQesm;
  final Function(String S) AddFaedah;
  final Function(int FaedahIndex) DeleteFaedah;
  final Function(int FaedahIndex, String NewFaedah) ModifyFaedah;
  Key key;
  Section(
      {this.IsEnglish,
      this.Content,
      this.AddFaedah,
      this.DeleteFaedah,
      this.DeleteQesm,
      this.ModifyFaedah,
      this.RenameQesm,
      this.key}) {
    //Get Data from disk
  }

  @override
  _SectionState createState() => _SectionState();
}

class _SectionState extends State<Section> {
  Future<void> ModifySectionDialog() async {
    TextEditingController section_Name = new TextEditingController();
    section_Name.text = widget.Content.Name;

    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            widget.IsEnglish ? 'Edit' : 'تعديل',
            textDirection:
                widget.IsEnglish ? TextDirection.ltr : TextDirection.rtl,
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                //Text('This is a demo alert dialog.'),
                TextFormField(
                  textDirection:
                      widget.IsEnglish ? TextDirection.ltr : TextDirection.rtl,
                  textAlign:
                      widget.IsEnglish ? TextAlign.left : TextAlign.right,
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
                onPressed: () {
                  widget.DeleteQesm();
                  Navigator.of(context).pop();
                },
                child: Text(widget.IsEnglish ? 'Delete' : 'مسح')),
            TextButton(
              child: Text(widget.IsEnglish ? 'Done' : 'تم'),
              onPressed: () {
                if (section_Name.text != widget.Content.Name) {
                  widget.RenameQesm(section_Name.text);
                }
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> AddFaedahDialog() async {
    TextEditingController Faedah = new TextEditingController();

    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            widget.IsEnglish ? 'Add a Point' : 'أضف عنصرًا',
            textDirection:
                widget.IsEnglish ? TextDirection.ltr : TextDirection.rtl,
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                //Text('This is a demo alert dialog.'),
                TextFormField(
                  textDirection:
                      widget.IsEnglish ? TextDirection.ltr : TextDirection.rtl,
                  textAlign:
                      widget.IsEnglish ? TextAlign.left : TextAlign.right,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.deepPurple)),
                    labelStyle: Theme.of(context).textTheme.subtitle2,
                    labelText: widget.IsEnglish ? 'Content' : 'المحتوي',
                  ),
                  controller: Faedah,
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(widget.IsEnglish ? 'Done' : 'تم'),
              onPressed: () {
                if (Faedah.text != '') widget.AddFaedah(Faedah.text);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> ModifyFaedaDialog(int FaedahIndex) async {
    TextEditingController section_Name = new TextEditingController();
    section_Name.text = widget.Content.Foaed[FaedahIndex];

    return showDialog<void>(
      context: context,
      barrierDismissible: true, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            widget.IsEnglish ? 'Edit' : 'تعديل',
            textDirection:
                widget.IsEnglish ? TextDirection.ltr : TextDirection.rtl,
            textAlign: widget.IsEnglish ? TextAlign.left : TextAlign.right,
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                //Text('This is a demo alert dialog.'),
                TextFormField(
                  textDirection:
                      widget.IsEnglish ? TextDirection.ltr : TextDirection.rtl,
                  textAlign:
                      widget.IsEnglish ? TextAlign.left : TextAlign.right,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.deepPurple)),
                    labelStyle: Theme.of(context).textTheme.subtitle2,
                    labelText: widget.IsEnglish ? 'Content' : 'المحتوي',
                  ),
                  controller: section_Name,
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
                onPressed: () {
                  widget.DeleteFaedah(FaedahIndex);
                  Navigator.of(context).pop();
                },
                child: Text(widget.IsEnglish ? 'Delete' : 'مسح',
                    textDirection: widget.IsEnglish
                        ? TextDirection.ltr
                        : TextDirection.rtl,
                    textAlign:
                        widget.IsEnglish ? TextAlign.left : TextAlign.right)),
            TextButton(
              child: Text(widget.IsEnglish ? 'Done' : 'تم'),
              onPressed: () {
                if (section_Name.text != widget.Content.Foaed[FaedahIndex])
                  widget.ModifyFaedah(FaedahIndex, section_Name.text);

                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double width = size.width;
    double height = size.height;
    double text_size = width / 19;
    TextStyle MyStyle = new TextStyle(
      fontSize: 20,
    );
    return Card(
      color: expanded ? Color(0xFFF4F4FF) : Colors.white,
      key: widget.key,
      child: Column(
        //shrinkWrap: false,
        children: [
          ExpansionTile(
            onExpansionChanged: (expand) {
              setState(() {
                expanded = expand;
              });
            },
            expandedCrossAxisAlignment: CrossAxisAlignment.center,
            leading: IconButton(
                icon: Icon(Icons.aspect_ratio),
                onPressed: () {
                  AddFaedahDialog();
                }),
            title: GestureDetector(
                onDoubleTap: () {
                  ModifySectionDialog();
                },
                child: Text(
                  '${widget.Content.Name}',
                  textDirection: IsEnglish(widget.Content.Name)
                      ? TextDirection.ltr
                      : TextDirection.rtl,
                  textAlign: TextAlign.center,
                  style: MyStyle,
                )),
            children: List<Widget>.generate(
              widget.Content.Foaed.length,
              (index) => GestureDetector(
                child: faedah(widget.Content.Foaed[index], index),
                onDoubleTap: () {
                  ModifyFaedaDialog(index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class faedah extends StatefulWidget {
  String faedah_;
  int Number;
  faedah(this.faedah_, this.Number);
  @override
  _faedahState createState() => _faedahState();
}

class _faedahState extends State<faedah> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double width = size.width;
    double height = size.height;
    double text_size = width / 19;
    return Card(
      child: ListTile(
        title: RichText(
          textDirection:
              IsEnglish(widget.faedah_) ? TextDirection.ltr : TextDirection.rtl,
          textAlign:
              IsEnglish(widget.faedah_) ? TextAlign.left : TextAlign.right,
          text: TextSpan(
              text: widget.faedah_,
              style: TextStyle(
                color: Colors.black, /* fontSize: text_size * 6 / 7*/
              )),
        ),
      ),
    );
  }
}
