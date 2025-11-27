import 'package:flutter/material.dart';
import 'package:weather/services/weather.dart';
import 'package:google_fonts/google_fonts.dart'; 
import 'package:flutter_spinkit/flutter_spinkit.dart'; 

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key, required this.locationWeather});
  final dynamic locationWeather;

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  WeatherModel weather = WeatherModel();
  int temperature = 0;
  String weatherIcon = '';
  String cityName = '';
  String weatherMessage = '';
  int conditionId = 0; 

  @override
  void initState() {
    super.initState();
    updateUI(widget.locationWeather);
  }

  // Fungsi untuk mendapatkan background image sesuai cuaca
  String getBackgroundImage(int condition) {
    if (condition < 300) {
      return 'https://images.unsplash.com/photo-1605727216801-e27ce1d0cc28?auto=format&fit=crop&w=1080&q=80'; // Thunder
    } else if (condition < 400) {
      return 'https://images.unsplash.com/photo-1556485689-33e55ab56127?auto=format&fit=crop&w=1080&q=80'; // Drizzle
    } else if (condition < 600) {
      return 'https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?auto=format&fit=crop&w=1080&q=80'; // Rain
    } else if (condition < 700) {
      return 'https://images.unsplash.com/photo-1477601263568-180e2c6d046e?auto=format&fit=crop&w=1080&q=80'; // Snow
    } else if (condition < 800) {
      return 'https://images.unsplash.com/photo-1485230905346-71acb9518d9c?auto=format&fit=crop&w=1080&q=80'; // Fog
    } else if (condition == 800) {
      return 'https://images.unsplash.com/photo-1601297183305-6df142704ea2?auto=format&fit=crop&w=1080&q=80'; // Sunny
    } else if (condition <= 804) {
      return 'https://images.unsplash.com/photo-1534088568595-a066f410bcda?auto=format&fit=crop&w=1080&q=80'; // Cloudy
    } else {
      return 'https://images.unsplash.com/photo-1601297183305-6df142704ea2?auto=format&fit=crop&w=1080&q=80'; // Default
    }
  }

  void updateUI(dynamic weatherData) {
    setState(() {
      if (weatherData == null) {
        temperature = 0;
        weatherIcon = 'Error 🚫';
        weatherMessage = 'Tidak dapat memuat cuaca';
        cityName = 'Lokasi Tidak Ditemukan';
        conditionId = 0; 
        return;
      }
      double temp = weatherData['main']['temp'];
      temperature = temp.toInt();
      conditionId = weatherData['weather'][0]['id']; 
      weatherIcon = weather.getWeatherIcon(conditionId);
      weatherMessage = weather.getMessage(temperature);
      cityName = weatherData['name'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            // Gambar background dinamis sesuai cuaca
            image: NetworkImage(getBackgroundImage(conditionId)),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.5),
              BlendMode.darken,
            ), // Lebih gelap
          ),
        ),
        constraints: const BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              
              Row(
                mainAxisAlignment: MainAxisAlignment.end, 
                children: <Widget>[
                  IconButton(
                    onPressed: () async {
                      
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return const Center(
                            child: SpinKitFadingCircle(
                              color: Colors.white,
                              size: 50.0,
                            ),
                          );
                        },
                        barrierDismissible: false, 
                      );

                      var weatherData = await weather.getLocationWeather();
                      if (context.mounted)
                        Navigator.pop(context); 
                      updateUI(weatherData);
                    },
                    icon: const Icon(
                      Icons.refresh,
                      size: 40.0,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              // BAGIAN TENGAH: Suhu & Icon Cuaca
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$temperature°',
                      style: GoogleFonts.poppins(
                        fontSize: 100,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      weatherIcon,
                      style: const TextStyle(fontSize: 80, color: Colors.white),
                    ),
                  ],
                ),
              ),
              // BAGIAN BAWAH: Pesan Cuaca & Kota
              Padding(
                padding: const EdgeInsets.only(right: 20.0, bottom: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      weatherMessage,
                      textAlign: TextAlign.right,
                      style: GoogleFonts.poppins(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'in $cityName',
                      textAlign: TextAlign.right,
                      style: GoogleFonts.poppins(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
