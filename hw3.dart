class CustomDuration {
  final int _milliSec;

  CustomDuration._(this._milliSec)
    : assert(_milliSec >= 0, 'Durration shall always be grater or equal to 0');

  factory CustomDuration.fromHours(int hour) {
    assert(hour >= 0);
    return CustomDuration._(hour * 60 * 60 * 1000);
  }

  factory CustomDuration.fromMinutes(int minute) {
    assert(minute >= 0);
    return CustomDuration._(minute * 60 * 1000);
  }

  factory CustomDuration.fromSec(int second) {
    assert(second >= 0);
    return CustomDuration._(second * 1000);
  }

  double get inSecond => _milliSec / 1000;

  CustomDuration operator +(CustomDuration other) {
    return CustomDuration._(_milliSec + other._milliSec);
  }

  CustomDuration operator -(CustomDuration other) {
    return CustomDuration._(_milliSec - other._milliSec);
  }

  bool operator >(CustomDuration other) {
    return _milliSec > other._milliSec;
  }

  bool operator <(CustomDuration other) {
    return _milliSec < other._milliSec;
  }

  @override
  String toString() => '$inSecond s ,$_milliSec ms';
}

void main() {
  var a1 = CustomDuration.fromHours(2);
  var a2 = CustomDuration.fromMinutes(53);
  var a3 = CustomDuration.fromSec(200);

  print(a2 > a3);
  print(a1 + a2);
  print(a1 - a3);
}
