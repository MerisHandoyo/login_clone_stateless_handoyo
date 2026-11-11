import 'dart:convert';

import 'package:coba_flutter/models/makanan_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ListmakananController extends GetxController {
  RxList<MakananModel> listMakanan = <MakananModel>[].obs;
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    getMakanan();
  }

  Future<void> getMakanan() async {
    try {
      isLoading.value = true;

      final url = Uri.parse(
        'https://dummyjson.com/products/category/groceries',
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);

        List<dynamic> products = data['products'];

        listMakanan.assignAll(
          products.map((item) => MakananModel.fromJson(item)).toList(),
        );
      } else {
        print('Gagal mengambil data: ${response.statusCode}');
      }
    } catch (e) {
      print('Terjadi kesalahan: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void removeMakanan(int index) {
    listMakanan.removeAt(index);
  }
}
