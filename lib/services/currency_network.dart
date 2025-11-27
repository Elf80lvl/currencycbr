import 'package:http/http.dart' as http;
import 'dart:convert';

class CurrencyNetwork {
  static const String _cbcUrl = 'https://www.cbr-xml-daily.ru/daily_json.js';

  /// Получает курс рубля к доллару из Центробанка РФ
  static Future<double?> getCurrencyCbr() async {
    try {
      final response = await http.get(Uri.parse(_cbcUrl));

      if (response.statusCode == 200) {
        final data = response.body;
        // Парсим JSON из ответа
        final usdRate = _parseUsdRate(data);
        return usdRate;
      } else {
        throw Exception('Failed to load currency rate: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching currency from CBR: $e');
      return null;
    }
  }

  /// Парсит курс доллара из JSON ответа
  static double? _parseUsdRate(String jsonData) {
    try {
      // Парсим JSON стандартным образом
      final Map<String, dynamic> jsonMap = jsonDecode(jsonData);

      if (jsonMap.containsKey('Valute') && jsonMap['Valute'] is Map) {
        final valute = jsonMap['Valute'] as Map<String, dynamic>;
        if (valute.containsKey('USD') && valute['USD'] is Map) {
          final usd = valute['USD'] as Map<String, dynamic>;
          if (usd.containsKey('Value')) {
            final value = usd['Value'];
            print('USD Value from JSON: $value (type: ${value.runtimeType})');

            // Значение может быть double или String
            if (value is double) {
              print('Parsed rate (double): $value');
              return value;
            } else if (value is int) {
              print('Parsed rate (int): $value');
              return value.toDouble();
            } else if (value is String) {
              final normalizedValue = value.replaceAll(',', '.');
              final rate = double.tryParse(normalizedValue);
              print('Parsed rate (string): $rate');
              return rate;
            }
          }
        }
      }
      return null;
    } catch (e) {
      print('Error parsing currency rate: $e');
      return null;
    }
  }
}
