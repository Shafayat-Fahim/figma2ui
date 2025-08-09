import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WeatherWidget(),
    );
  }
}

class WeatherWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF5E4AE3), // Purple background
      appBar: AppBar(
        title: Text('North America'),
        backgroundColor: Color(0xFF5E4AE3),
        elevation: 0,
        actions: [Icon(Icons.access_time)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Temperature Information
            Row(
              children: [
                Text(
                  'Max: 24°C | Min: 18°C',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
            SizedBox(height: 10),
            // 7-Days Forecast
            Container(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildForecastCard(19, 'Mon', Icons.cloud),
                  _buildForecastCard(18, 'Tue', Icons.cloud_outlined),
                  _buildForecastCard(18, 'Wed', Icons.cloud), // Changed to cloud
                  _buildForecastCard(19, 'Thu', Icons.storm),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Air Quality
            Container(
              padding: EdgeInsets.all(10),
              color: Colors.white,
              child: Column(
                children: [
                  Text('Air Quality', style: TextStyle(fontSize: 18)),
                  SizedBox(height: 10),
                  Text('3 - Low Health Risk', style: TextStyle(fontSize: 16)),
                  SizedBox(height: 10),
                  Text('UV Index', style: TextStyle(fontSize: 16)),
                  Text('4 - Moderate', style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Sunrise/Sunset
            Container(
              padding: EdgeInsets.all(10),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Sunrise', style: TextStyle(fontSize: 16)),
                      Text('5:28 AM', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Sunset', style: TextStyle(fontSize: 16)),
                      Text('7:25 PM', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForecastCard(int temp, String day, IconData icon) {
    return Container(
      width: 90,
      margin: EdgeInsets.symmetric(horizontal: 5),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.purple.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blue, size: 30),
          SizedBox(height: 5),
          Text('$temp°C', style: TextStyle(color: Colors.black, fontSize: 16)),
          SizedBox(height: 5),
          Text(day, style: TextStyle(color: Colors.black, fontSize: 14)),
        ],
      ),
    );
  }
}