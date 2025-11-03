class Weather{
  final String main;
  final String description;
  final double temp;
  final int conditionId;
  final int humidity;
  final double windSpeed;
  final double feelsLike;

  Weather({required this.main,
    required this.description,
    required this.temp,
    required this.conditionId,
     required this.humidity,
    required this.windSpeed,
    required this.feelsLike});


factory Weather.fromJson(Map<String, dynamic> json) {
return Weather(
   main:json['weather'][0]['main'],
  description: json['weather'][0]['description'],
  temp: json['main']['temp'],
  conditionId: json['weather'][0]['id'],
  humidity: json['main']['humidity'],
  windSpeed: json['wind']['speed'],
  feelsLike: json['main']['feels_like'],


);
}
}
