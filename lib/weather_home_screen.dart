import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secrets.dart';
import 'dart:convert'; // Add this import for JSON parsing

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key}); 

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  double temp =0;
  
  get data => null;
  @override
  void initState() {
    super.initState();
    getCurrentWeather();
  }

  Future<void> getCurrentWeather() async {
    try {
      String cityName = 'london';
      final res = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?q=$cityName,uk&APPID=$openWeatherAPIKey'
        )
      );
      
      // Check if the response is successful
      if (res.statusCode == 200) {
        // Parse the JSON string to a Map for better debugging
        final Map<String, dynamic> jsonData = jsonDecode(res.body);
        
        // Pretty print the JSON with indentation for better readability
        final prettyJson = const JsonEncoder.withIndent('  ').convert(jsonData);
        
        // Log the formatted JSON data to console
        debugPrint('Weather API Response:');
        debugPrint(prettyJson);
        // Assign the temperature value from the JSON data
        temp = jsonData['main']['temp'];
      } else {
        // Log error responses
        debugPrint('Error: ${res.statusCode}');
        debugPrint('Response: ${res.body}');
      }

    } catch (e) {
      // Catch and log any exceptions
      debugPrint('Exception occurred: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              // Refresh weather data when button is pressed
              setState(() {
                getCurrentWeather();
              });
            },
            icon: const Icon(Icons.refresh),
          )
        ],
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Big main weather card
              Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children:  [
                      Text(
                        '$temp F',
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 12),
                      Icon(Icons.cloud, size: 60),
                      SizedBox(height: 12),
                      Text('Cloudy'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Weather Forecast',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Forecast cards row with horizontal scrolling
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: 120,
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: const [
                              Text('00:00', style: TextStyle(fontSize: 20)),
                              SizedBox(height: 8),
                              Icon(Icons.cloud, size: 40),
                              SizedBox(height: 8),
                              Text('Cloudy'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 120,
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: const [
                              Text('03:00', style: TextStyle(fontSize: 20)),
                              SizedBox(height: 8),
                              Icon(Icons.water_drop_sharp, size: 40),
                              SizedBox(height: 8),
                              Text('Rain'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 120,
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: const [
                              Text('06:00', style: TextStyle(fontSize: 20)),
                              SizedBox(height: 8),
                              Icon(Icons.sunny, size: 40),
                              SizedBox(height: 8),
                              Text('Sunny'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 120,
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            children: const [
                              Text('09:00', style: TextStyle(fontSize: 20)),
                              SizedBox(height: 8),
                              Icon(Icons.wb_cloudy, size: 40),
                              SizedBox(height: 8),
                              Text('Cloudy'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              const Text(
                'Additional Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Additional info row
              Card(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: const [
                        Icon(Icons.water_drop, size: 32),
                        SizedBox(height: 8),
                        Text('Humidity', style: TextStyle(fontSize: 16)),
                        SizedBox(height: 8),
                        Text('91%', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                    Column(
                      children: const [
                        Icon(Icons.air, size: 32),
                        SizedBox(height: 8),
                        Text('Wind', style: TextStyle(fontSize: 16)),
                        SizedBox(height: 8),
                        Text('5 km/h', style: TextStyle(fontSize: 18)),
                      ],
                    ),
                    Column(
                      children: const [
                        Icon(Icons.thermostat, size: 32),
                        SizedBox(height: 8),
                        Text('Pressure', style: TextStyle(fontSize: 16)),
                        SizedBox(height: 8),
                        Text('1013 hPa', style: TextStyle(fontSize: 18)),
                      ],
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