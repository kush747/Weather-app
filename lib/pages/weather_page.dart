import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../services/citynames_service.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final cityController = TextEditingController();
  final WeatherService weatherService = WeatherService();
  final CityService cityService = CityService();

  Weather? weather;
  bool isLoading = false;
  List<String> citySuggestions = [];

  void getCitySuggestions(String query) async {
    final suggestions = await cityService.fetchCitySuggestions(query);
    setState(() {
      citySuggestions = suggestions;
    });
  }

  void getWeather(String city) async {
    FocusScope.of(context).unfocus();
    setState(() {
      isLoading = true;
      citySuggestions.clear();
    });
    try {
      final data = await weatherService.fetchWeather(city);
      setState(() {
        weather = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('City not found')),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  String getBackgroundImage(int conditionId) {
    if (conditionId < 600) return 'assetss/animation/rain.json';
    if (conditionId < 700) return 'assetss/animation/snow.json';
    if (conditionId == 800) return 'assetss/animation/sun.json';
    return 'assetss/animation/cloud.json';
  }

  Color getBackgroundColor(int conditionId) {
    if (conditionId < 600) return Colors.grey.shade700;
    if (conditionId < 700) return Colors.white70;
    if (conditionId == 800) return Colors.blue.shade300;
    return Colors.grey.shade400;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade300, Colors.blueGrey.shade900],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: cityController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.85),
                    hintText: 'Enter city name',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: getCitySuggestions,
                ),
              ),

              if (citySuggestions.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    itemCount: citySuggestions.length,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: Icon(Icons.location_city, color: Colors.blueAccent),
                          title: Text(
                            citySuggestions[index],
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          onTap: () {
                            cityController.text = citySuggestions[index];
                            getWeather(citySuggestions[index]);
                          },
                        ),
                      );
                    },
                  ),
                ),


              if (isLoading)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(),
                ),

              if (weather != null && !isLoading)
                Expanded(
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 800),
                    curve: Curves.easeInOut,
                    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: getBackgroundColor(weather!.conditionId)
                          .withOpacity(0.7),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 6),
                        )
                      ],
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Lottie.asset(
                            getBackgroundImage(weather!.conditionId),
                            width: 120,
                            height: 120,
                            repeat: true,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(height: 16),
                          Text(
                            '${weather!.temp.toStringAsFixed(1)}°C',
                            style: TextStyle(
                              fontSize: 50,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            weather!.main,
                            style: TextStyle(fontSize: 28, color: Colors.white70),
                          ),
                          SizedBox(height: 6),
                          Text(
                            weather!.description,
                            style: TextStyle(fontSize: 22, color: Colors.white60),
                          ),
                          SizedBox(height: 35),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                children: [
                                  Icon(Icons.water_drop, color: Colors.white70),
                                  SizedBox(height: 4),
                                  Text('Humidity',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text('${weather!.humidity}%',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                              Column(
                                children: [
                                  Icon(Icons.air, color: Colors.white70),
                                  SizedBox(height: 4),
                                  Text('Wind',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text('${weather!.windSpeed} km/h',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                              Column(
                                children: [
                                  Icon(Icons.thermostat, color: Colors.white70),
                                  SizedBox(height: 4),
                                  Text('Feels Like',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text('${weather!.feelsLike}°C',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
