/// Response models for the Weather API.

/// API Response wrapper.
class WeatherforecastResponse {
  final String status;
  final dynamic error;
  final WeatherforecastData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WeatherforecastResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WeatherforecastResponse.fromJson(Map<String, dynamic> json) => WeatherforecastResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WeatherforecastData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Weather API.

class WeatherforecastData {
  num? tempC;
  num? tempF;
  num? windMph;
  num? windKph;
  num? windDegree;
  String? windDir;
  bool? isDay;
  String? uvRisk;
  WeatherforecastDataLocation? location;
  num? pressureMb;
  num? pressureIn;
  num? precipMm;
  num? precipIn;
  num? feelslikeC;
  num? feelslikeF;
  num? visKm;
  num? visMiles;
  num? gustMph;
  num? gustKph;
  List<WeatherforecastDataForecastItem>? forecast;
  WeatherforecastDataForecastsummary? forecastSummary;

  WeatherforecastData({
    this.tempC,
    this.tempF,
    this.windMph,
    this.windKph,
    this.windDegree,
    this.windDir,
    this.isDay,
    this.uvRisk,
    this.location,
    this.pressureMb,
    this.pressureIn,
    this.precipMm,
    this.precipIn,
    this.feelslikeC,
    this.feelslikeF,
    this.visKm,
    this.visMiles,
    this.gustMph,
    this.gustKph,
    this.forecast,
    this.forecastSummary,
  });

  factory WeatherforecastData.fromJson(Map<String, dynamic> json) => WeatherforecastData(
      tempC: json['tempC'],
      tempF: json['tempF'],
      windMph: json['windMph'],
      windKph: json['windKph'],
      windDegree: json['windDegree'],
      windDir: json['windDir'],
      isDay: json['isDay'],
      uvRisk: json['uvRisk'],
      location: json['location'] != null ? WeatherforecastDataLocation.fromJson(json['location']) : null,
      pressureMb: json['pressureMb'],
      pressureIn: json['pressureIn'],
      precipMm: json['precipMm'],
      precipIn: json['precipIn'],
      feelslikeC: json['feelslikeC'],
      feelslikeF: json['feelslikeF'],
      visKm: json['visKm'],
      visMiles: json['visMiles'],
      gustMph: json['gustMph'],
      gustKph: json['gustKph'],
      forecast: (json['forecast'] as List?)?.map((e) => WeatherforecastDataForecastItem.fromJson(e)).toList(),
      forecastSummary: json['forecastSummary'] != null ? WeatherforecastDataForecastsummary.fromJson(json['forecastSummary']) : null,
    );
}

class WeatherforecastDataLocation {
  String? name;
  String? region;
  String? country;
  num? latitude;
  num? longitude;
  String? timezone;
  String? localTime;

  WeatherforecastDataLocation({
    this.name,
    this.region,
    this.country,
    this.latitude,
    this.longitude,
    this.timezone,
    this.localTime,
  });

  factory WeatherforecastDataLocation.fromJson(Map<String, dynamic> json) => WeatherforecastDataLocation(
      name: json['name'],
      region: json['region'],
      country: json['country'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      timezone: json['timezone'],
      localTime: json['localTime'],
    );
}

class WeatherforecastDataForecastItem {
  String? date;
  String? condition;
  num? maxtempC;
  num? maxtempF;
  num? mintempC;
  num? mintempF;
  num? avgtempC;
  num? avgtempF;
  num? maxwindMph;
  num? maxwindKph;
  num? avghumidity;
  num? uv;
  num? willItRain;
  num? chanceOfRain;
  num? willItSnow;
  num? chanceOfSnow;
  num? totalprecipMm;
  num? totalprecipIn;
  num? totalsnowCm;
  num? avgvisKm;
  num? avgvisMiles;

  WeatherforecastDataForecastItem({
    this.date,
    this.condition,
    this.maxtempC,
    this.maxtempF,
    this.mintempC,
    this.mintempF,
    this.avgtempC,
    this.avgtempF,
    this.maxwindMph,
    this.maxwindKph,
    this.avghumidity,
    this.uv,
    this.willItRain,
    this.chanceOfRain,
    this.willItSnow,
    this.chanceOfSnow,
    this.totalprecipMm,
    this.totalprecipIn,
    this.totalsnowCm,
    this.avgvisKm,
    this.avgvisMiles,
  });

  factory WeatherforecastDataForecastItem.fromJson(Map<String, dynamic> json) => WeatherforecastDataForecastItem(
      date: json['date'],
      condition: json['condition'],
      maxtempC: json['maxtempC'],
      maxtempF: json['maxtempF'],
      mintempC: json['mintempC'],
      mintempF: json['mintempF'],
      avgtempC: json['avgtempC'],
      avgtempF: json['avgtempF'],
      maxwindMph: json['maxwindMph'],
      maxwindKph: json['maxwindKph'],
      avghumidity: json['avghumidity'],
      uv: json['uv'],
      willItRain: json['willItRain'],
      chanceOfRain: json['chanceOfRain'],
      willItSnow: json['willItSnow'],
      chanceOfSnow: json['chanceOfSnow'],
      totalprecipMm: json['totalprecipMm'],
      totalprecipIn: json['totalprecipIn'],
      totalsnowCm: json['totalsnowCm'],
      avgvisKm: json['avgvisKm'],
      avgvisMiles: json['avgvisMiles'],
    );
}

class WeatherforecastDataForecastsummary {
  String? rainExpectedOn;
  num? daysWithRain;
  String? tempTrend;
  num? tempTrendC;
  num? maxChanceOfRain;

  WeatherforecastDataForecastsummary({
    this.rainExpectedOn,
    this.daysWithRain,
    this.tempTrend,
    this.tempTrendC,
    this.maxChanceOfRain,
  });

  factory WeatherforecastDataForecastsummary.fromJson(Map<String, dynamic> json) => WeatherforecastDataForecastsummary(
      rainExpectedOn: json['rainExpectedOn'],
      daysWithRain: json['daysWithRain'],
      tempTrend: json['tempTrend'],
      tempTrendC: json['tempTrendC'],
      maxChanceOfRain: json['maxChanceOfRain'],
    );
}

class WeatherforecastRequest {
  String city;
  bool? forecast;
  bool? hourly;

  WeatherforecastRequest({
    required this.city,
    this.forecast,
    this.hourly,
  });

  Map<String, dynamic> toJson() => {
      'city': city,
      if (forecast != null) 'forecast': forecast,
      if (hourly != null) 'hourly': hourly,
    };
}
