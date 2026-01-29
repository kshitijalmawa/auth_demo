class Session {
  Session._();

  static final Session _instance = Session._();
  static Session get instance => _instance;

  String? authToken;
}
