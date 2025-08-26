import 'package:flutter/material.dart';
import 'Component.dart';
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:io';
import 'package:flutter/services.dart';
import 'StorageManagement.dart' as SM;


bool IsEnglish(String S)
{
  if(S==null || S=='' || S.length<1)
    return false;
  if('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ'.contains(S[0]))
    return true;
  else
    return false;
}

class Doc_Viewer extends StatefulWidget {
  Doc_Viewer({this.Content}){

  }
  List<Section_> Content;
  @override
  _Doc_ViewerState createState() => _Doc_ViewerState();
}

class _Doc_ViewerState extends State<Doc_Viewer> {

@override
void initState()
{
  super.initState();
  generateDocument();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold();

  }
}
const PdfColor lightGreen = PdfColor.fromInt(0xffcdf1e7);

class _Category extends pw.StatelessWidget {
  _Category({@required this.title});

  final String title;

  @override
  pw.Widget build(pw.Context context) {
    return pw.Container(
        decoration: const pw.BoxDecoration(
          color: lightGreen,
          borderRadius: pw.BorderRadius.all(pw.Radius.circular(6)),
        ),
        margin: const pw.EdgeInsets.only(bottom: 10, top: 20),
        padding: const pw.EdgeInsets.fromLTRB(10, 7, 10, 4),
        child: pw.Text(title, textScaleFactor: 1.5,textDirection: pw.TextDirection.rtl));
  }
}


 Future<Uint8List> generateDocument({String user_Header,String save_directory,List<Section_>Content,PdfPageFormat format, String AddionalContent}) async {
PdfPageFormat format = PdfPageFormat.a4;

var myTheme = pw.ThemeData.withFont(
  base: pw.Font.ttf(await rootBundle.load("asset/arial.ttf")),
  bold: pw.Font.ttf(await rootBundle.load("asset/Cairo-SemiBold.ttf")),
  //italic: pw.Font.ttf(await rootBundle.load("asset/DUBAI-LIGHT.TTF")),
 // boldItalic: pw.Font.ttf(await rootBundle.load("assets/OpenSans-BoldItalic.ttf")),
);

final doc = pw.Document(pageMode: PdfPageMode.outlines,theme: myTheme);

doc.addPage(pw.MultiPage(textDirection:IsEnglish(user_Header)?pw.TextDirection.ltr:pw.TextDirection.rtl,
pageFormat:
PdfPageFormat.letter.copyWith(marginBottom: 1.5 * PdfPageFormat.cm),
crossAxisAlignment: pw.CrossAxisAlignment.start,
header: (pw.Context context) {
if (context.pageNumber == 1) {
//return pw.SizedBox();
}
return (user_Header== null || user_Header==''||user_Header.length<1)?pw.Container():pw.Container(
alignment: pw.Alignment.centerRight,
margin: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
padding: const pw.EdgeInsets.only(bottom: 3.0 * PdfPageFormat.mm),
decoration: const pw.BoxDecoration(
border: pw.Border(
bottom: pw.BorderSide(width: 0.5, color: PdfColors.grey))),
child:pw.Align( alignment: pw.Alignment.center,
    child:pw.Text(user_Header,textDirection:IsEnglish(user_Header)?pw.TextDirection.ltr:pw.TextDirection.rtl,//textAlign:IsEnglish(user_Header)?TextAlign.left:pw.TextAlign.right,
style: pw.Theme.of(context)
    .defaultTextStyle
    .copyWith(color: PdfColors.black,wordSpacing: 1),textScaleFactor: 2,)
));
},
footer: (pw.Context context) {
return pw.Container(
alignment: IsEnglish(user_Header)?pw.Alignment.centerLeft:pw.Alignment.centerRight,
margin: const pw.EdgeInsets.only(top: 1.0 * PdfPageFormat.cm),
child: pw.Text(IsEnglish(user_Header)?'Page ${context.pageNumber} of ${context.pagesCount}':
'صفحة${context.pageNumber}من${context.pagesCount}',textDirection:IsEnglish(user_Header)?pw.TextDirection.ltr:pw.TextDirection.rtl,
style: pw.Theme.of(context)
    .defaultTextStyle
    .copyWith(color: PdfColors.grey)));
},
build: (pw.Context context) => <pw.Widget>[

  pw.Column(children:Content.map((e) => pw.Column(children:[_Category(title: e.Name),pw.Column(children:Content[Content.indexOf(e)].Foaed.map((f) =>pw.Align(alignment:IsEnglish(f)?pw.Alignment.centerLeft:pw.Alignment.centerRight,child:pw.Container(child: IsEnglish(f)?pw.Bullet(text:f,):ARBullet(text: ' ● '+f,textAlign:pw.TextAlign.right,)))).toList())])).toList()),
  /*pw.Expanded(child:pw.Column(children:Content.map((e) => pw.Column(children:[_Category(title: e.Name),pw.Column(children:Content[Content.indexOf(e)].Foaed.map((f) =>pw.Align(alignment:IsEnglish(f)?pw.Alignment.centerLeft:pw.Alignment.centerRight,child:pw.Row(children:f.split(' ').map((e) => IsEnglish(e)?pw.Bullet(text:e,):ARBullet(text: ' ● '+e,textAlign:pw.TextAlign.right,)).toList()))).toList())])).toList()),
  ),*/
  (AddionalContent== null || AddionalContent==''||AddionalContent.length<1)?pw.Container():
  pw.Container(width: 40),(AddionalContent!= null && AddionalContent!=null &&AddionalContent.length>1)?
  IsEnglish(AddionalContent)?pw.Paragraph(text: AddionalContent):ARBullet(text: AddionalContent):pw.Container()
  ,pw.Padding(padding: const pw.EdgeInsets.all(10)),
]));

//final file = File(await SM.project_path()+"/Foaed.pdf");
   if(save_directory==null)
     print('Directory failed');
   String P;
   if(save_directory!=null)
     P=save_directory;
   else
     return null;

   print(P);
   if(!Directory(P).existsSync())
   Directory(P).create(recursive: true);
   P+="/MyDocument.pdf";
   File file = File(P);

   await file.writeAsBytes(await doc.save());
return await doc.save();
}
class ARBullet extends pw.StatelessWidget {
  ARBullet(
      {this.text,
        this.textAlign = pw.TextAlign.right,
        this.style,
        this.margin = const pw.EdgeInsets.only(bottom: 2.0 * PdfPageFormat.mm),
        this.padding,
        this.bulletSize = 2.0 * PdfPageFormat.mm,
        this.bulletMargin = const pw.EdgeInsets.only(
          top: 1.5 * PdfPageFormat.mm,
          left: 5.0 * PdfPageFormat.mm,
          right: 2.0 * PdfPageFormat.mm,
        ),
        this.bulletShape = pw.BoxShape.circle,
        this.bulletColor = PdfColors.black});
  final String text;
  final pw.TextAlign textAlign;
  final pw.TextStyle style;
  final pw.EdgeInsets margin;
  final pw.EdgeInsets padding;
  final pw.EdgeInsets bulletMargin;
  final double bulletSize;
  final pw.BoxShape bulletShape;

  final PdfColor bulletColor;
String parse(String text,int limit)
{String s='';int c=0;
  List<String> L = text.split(' ');
  L.forEach((word) {if((c+word.length)>=limit)
  {
    s+='\n      ';s+=word;c=0;
  }
  s+=' ';s+=word;c+=word.length+1;
  });
return s;
}
  @override
  pw.Widget build(pw.Context context) {
    return pw.Container(alignment: pw.Alignment.topRight,
      margin: margin,width: 3000,constraints: pw.BoxConstraints(),
      padding: padding,//constraints: pw.BoxConstraints(maxWidth:300),
      child:
          pw.RichText(text:pw.TextSpan(text:parse(text, 85),style: pw.TextStyle(fontSize: 16)),textDirection: pw.TextDirection.rtl,/*textAlign: pw.TextAlign.left,*/),

    );
  }
}