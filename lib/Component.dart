import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class Section_{
  String Name;
  List<String>Foaed = [];
  bool selected = false;

  Section_({this.Name,this.Foaed});
  Section_.fromJson(Map<String, dynamic> json)
      : Name = json['Name'],
        Foaed = json['Foaed'];

  Map<String, dynamic> toJson() =>
      {
        'Name': Name,
        'Foaed': Foaed,
      };

LoadContent(String S)
async
{
  String data = await rootBundle.loadString('assets/json/$Name.json');
  Foaed = json.decode(data);
}

}