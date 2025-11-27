import 'package:weather/services/location.dart';
import 'package:weather/services/networking.dart';

const apiKey = '222a5a38c2ea945dc63245dd6c94a136';
const openWeatherMapURL = 'https://api.openweathermap.org/data/2.5/weather';

class WeatherModel {
  Future<dynamic> getLocationWeather() async {
    // 1. Cari Lokasi
    Location location = Location();
    await location.getCurrentLocation();

    // 2. Minta Data Cuaca berdasarkan lokasi
    NetworkHelper networkHelper = NetworkHelper(
      '$openWeatherMapURL?lat=${location.latitude}&lon=${location.longitude}&appid=$apiKey&units=metric',
    );

    var weatherData = await networkHelper.getData();
    return weatherData;
  }

  String getWeatherIcon(int condition) {
    if (condition < 300) return '🌩';
    if (condition < 400) return '🌧';
    if (condition < 600) return '☔️';
    if (condition < 700) return '☃️';
    if (condition < 800) return '🌫';
    if (condition == 800) return '☀️';
    if (condition <= 804) return '☁️';
    return '🤷‍';
  }

  String getMessage(int temp) {
    if (temp > 25) return 'Es Teh Kampul Sedap Betul Ni🥤';
    if (temp > 20) return 'Celana Gajah Masih Aman Dipakai👖';
    if (temp < 10) return 'Siapin Hoodie Ungu Favoritmu🧥';
    return 'Bawa mantel jaga-jaga';
  }
}
