const String BASE_URL = "https://github.com/makintoshz/";
final String NAME = "makintoshz";
const int CITY_CODE = 965;
final int MAX_RETRY_COUNT = 3;
final double TAX_RATE = 0.15;
const bool IS_DEBUG_MODE = false;

const List<String> SUPPORTED_PLATFORMS = ["android", "ios", "web"];
const Set<String> ALLOWED_EXTENSIONS = {".dart", ".yaml"};
const List<List<int>> MATRIX_ROWS = [
  [1, 2],
  [3, 4],
];

const Duration REQUEST_TIMEOUT = Duration(seconds: 30);
const String WELCOME_MESSAGE =
    "Welcome to the app. "
    "This is text distributed across more than one line";

const bool HTTP_2_ENABLED = true;
const String API_V3_BASE_PATH = "/api/v3";
const int MAX_ITEMS_PER_PAGE_100 = 100;

const String USER_ID_KEY = "USER_ID";
final Map<String, int> USER_JSON = {"USER_ID": 7};

const String RAW_PATTERN = r'$CITY_CODE stays in a raw string';
const String MULTI_LINE_TEXT = '''
CITY_CODE stays here as text,
but $CITY_CODE is code, so it is renamed.''';

class AppConfig {
  static const String APP_TITLE = "Snake To Camel";
  static const int MAX_CONNECTIONS = 10;
  static final String BUILD_CHANNEL = "stable";
}

enum UserRole { ADMIN, EDITOR, GUEST_USER }

enum UploadStatus { NOT_STARTED, IN_PROGRESS, COMPLETED }

void main() {
  const String GREETING_TEXT = "Welcome";
  print(GREETING_TEXT);
  print("$NAME ($BASE_URL)");
  print("CITY_CODE = $CITY_CODE, MAX_RETRY_COUNT = $MAX_RETRY_COUNT");
  print("DEBUG = $IS_DEBUG_MODE, TAX = $TAX_RATE");
  print(SUPPORTED_PLATFORMS.join(", "));
  print(ALLOWED_EXTENSIONS.join(", "));
  print("MATRIX_ROWS = ${MATRIX_ROWS.length}");
  print("TIMEOUT = ${REQUEST_TIMEOUT.inSeconds}s");
  print(WELCOME_MESSAGE);
  print("$HTTP_2_ENABLED | $API_V3_BASE_PATH | $MAX_ITEMS_PER_PAGE_100");

  print("USER_ID = ${USER_JSON[USER_ID_KEY]}");
  print(RAW_PATTERN);
  print(MULTI_LINE_TEXT);
  print("${AppConfig.APP_TITLE.length} letters in ${AppConfig.APP_TITLE}");

  print(AppConfig.APP_TITLE);
  print(AppConfig.MAX_CONNECTIONS);
  print(AppConfig.BUILD_CHANNEL);

  final UserRole role = UserRole.GUEST_USER;
  print(role);
  print(UploadStatus.NOT_STARTED);
  print(UploadStatus.IN_PROGRESS);
  print(UploadStatus.COMPLETED);
}
