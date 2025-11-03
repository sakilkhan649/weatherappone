
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import '../Model/model.dart';
import '../Servicess/weathe_servicess.dart';

class WeatherController extends GetxController {
  final WeatherService _weatherService = WeatherService();

  var isLoading = true.obs;
  var weatherData = Rxn<WeatherModel>();
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getCurrentLocationWeather();
  }

  Future<void> getCurrentLocationWeather() async {
    try {
      isLoading.value = true;
      Position position = await _determinePosition();

      final weather = await _weatherService.getForecast(
        '${position.latitude},${position.longitude}',
        3,
      );

      weatherData.value = weather;
      isLoading.value = false;
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
    }
  }

  Future<void> getWeatherByCity(String city) async {
    try {
      isLoading.value = true;
      final weather = await _weatherService.getForecast(city, 3);
      weatherData.value = weather;
      isLoading.value = false;
    } catch (e) {
      errorMessage.value = e.toString();
      isLoading.value = false;
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied');
    }

    return await Geolocator.getCurrentPosition();
  }
}
