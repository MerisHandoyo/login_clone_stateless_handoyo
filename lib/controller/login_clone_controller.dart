import 'dart:convert';

import 'package:coba_flutter/models/login_model.dart';
import 'package:coba_flutter/pages/main_menu_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LoginCloneController extends GetxController{
  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();
 
  var isLoading = false.obs;

  var loginModel = Rxn<LoginModel>();

  void login() async{
    if(txtUsername.text.toString().isEmpty || txtPassword.text.toString().isEmpty){
      Get.snackbar("error", "username dan password harus diisi");

    }else{
      try {
        isLoading.value = true;
        final url = Uri.parse("https://mediadwi.com/api/latihan/login");

        final response = await http.post(url, body:{
          "username" : txtUsername.text.toString(),
          "password" : txtPassword.text.toString()
        });
         isLoading.value = false;
         if(response.statusCode == 200){
          loginModel.value = loginModelFromJson(response.body);
          if(loginModel.value?.status == true){
            Get.snackbar("berhasil", loginModel.value!.message.toString());
            Get.offAllNamed('/main_menu');
          }else{
            Get.snackbar("gagal", "cek internet connection");
          }
         }

      } catch (e) {
        Get.snackbar("gagal", e.toString());
      }
    }
  }
}