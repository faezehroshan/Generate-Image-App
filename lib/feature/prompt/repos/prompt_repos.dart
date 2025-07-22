import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class PromptRepo {
  static Future<Uint8List?> generateImage(String prompt) async {
    try {
      String url = 'https://api.vyro.ai/v2/image/generations';

      Map<String, dynamic> header = {
        'Authorization':
            'Bearer vk-FfaeknFAVwBgY2JEMhZrmAaqXUlk81Z4M3GRDzplPCC288'
      };

      Map<String, dynamic> payload = {
        'prompt': prompt,
        'style': "realistic",
        'aspect_ratio': "1:1",
        'seed': "1"
      };

      FormData formData = FormData.fromMap(payload);

      Dio dio = Dio();
      dio.options =
          BaseOptions(headers: header, responseType: ResponseType.bytes);

      final response = await dio.post(url, data: formData);
      if (response.statusCode == 200) {
        log(response.data.runtimeType.toString());
        Uint8List uint8list = Uint8List.fromList(response.data);

        return uint8list;
      } else {
        return null;
      }
    } catch (e) {
      log(e.toString());
    }
  }
}
