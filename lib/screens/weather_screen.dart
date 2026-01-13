import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({Key? key}) : super(key: key);

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  late Future<Weather> weatherFuture;

  @override
  void initState() {
    super.initState();
    // Default city
    weatherFuture = WeatherService.getWeather('Malabon');
  }

  void _searchWeather() {
    final String city = _cityController.text.trim();
    if (city.isEmpty) return;

    setState(() {
      weatherFuture = WeatherService.getWeather(city);
    });
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Extend body behind AppBar for a seamless look
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'WEATHER',
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade800,
              Colors.blue.shade400,
              Colors.lightBlue.shade200,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // --- Simple Search Bar ---
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: TextField(
                    controller: _cityController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search city...',
                      hintStyle: const TextStyle(color: Colors.white70),
                      border: InputBorder.none,
                      prefixIcon: const Icon(Icons.search, color: Colors.white70),
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onSubmitted: (_) => _searchWeather(),
                  ),
                ),

                const SizedBox(height: 40),

                // --- Weather Content ---
                FutureBuilder<Weather>(
                  future: weatherFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Padding(
                        padding: EdgeInsets.only(top: 50),
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    if (snapshot.hasError) {
                      return _buildErrorState(snapshot.error.toString());
                    }

                    if (snapshot.hasData) {
                      final weather = snapshot.data!;
                      return _buildWeatherInfo(weather);
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherInfo(Weather weather) {
    return Column(
      children: [
        // City & Icon
        Text(
          weather.city.toUpperCase(),
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w300,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 10),
        const Icon(Icons.cloud, size: 100, color: Colors.white),

        // Temperature
        Text(
          '${weather.temperature.toStringAsFixed(1)}°',
          style: const TextStyle(
            fontSize: 100,
            fontWeight: FontWeight.w200,
            color: Colors.white,
          ),
        ),

        // Description
        Text(
          weather.description.toUpperCase(),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white70,
            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 60),

        // --- Detail Cards ---
        Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDetailItem(Icons.water_drop_outlined, '${weather.humidity}%', 'Humidity'),
              Container(width: 1, height: 40, color: Colors.white24),
              _buildDetailItem(Icons.air_rounded, '${weather.windSpeed} km/h', 'Wind'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildErrorState(String error) {
    return Padding(
      padding: const EdgeInsets.only(top: 50),
      child: Column(
        children: [
          const Icon(Icons.error_outline, color: Colors.white70, size: 60),
          const SizedBox(height: 20),
          Text(
            error.contains('404') ? 'City not found' : 'Something went wrong',
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}