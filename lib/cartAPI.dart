

import 'dart:convert';

import 'package:http/http.dart' as http;

import 'CartModel.dart';

class cartApi{


  Future<List<CartModel>> fatch() async{
    final url="https://dummyjson.com/carts";
    var response= await http.get(Uri.parse(url));
    if(response.statusCode==200){
      // return [CartModel.fromJson(jsonDecode(response.body))];
      var jsondata= jsonDecode(response.body);
      var list=List.generate(jsondata['carts'].length,(index)=> CartModel.fromJson(jsondata['carts'][index]));
      return list;
    }
    else{
      throw Exception("faild to load");
    }
  }
}