extension DynamicX on dynamic {
  static T? tryField<T>(dynamic data, dynamic Function(dynamic data) selector) {
    try {
      return selector(data) as T?;
    } on Error {
      return null;
    }
  }
}