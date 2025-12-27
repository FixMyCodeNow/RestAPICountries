import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/country_model.dart';

class CountryService {
  static const _baseUrl = 'https://restcountries.com/v3.1/independent?status=true';

  Future<List<Country>> getAllCountries() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Country.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load countries');
    }
  }
}
