const int BAUD_RATE     = 9600;
const int SEND_INTERVAL = 50;

// 静止時の基準値 (実測値に合わせた)
const int X_CENTER = 514;
const int Y_CENTER = 522;

// この値以上ズレたら「傾いている」と判定
// まず80で試して、感度が足りなければ50に下げる
const int TILT_THRESHOLD = 80;

unsigned long lastSendTime = 0;

void setup() {
  Serial.begin(BAUD_RATE);
  Serial.println("READY");
}

void loop() {
  unsigned long now = millis();
  if ((now - lastSendTime) >= SEND_INTERVAL) {
    lastSendTime = now;

    int x = analogRead(A0);
    int y = analogRead(A1);

    int dx = abs(x - X_CENTER);
    int dy = abs(y - Y_CENTER);

    // デバッグ確認用 (動作確認できたらコメントアウト)
    Serial.print("X:"); Serial.print(x);
    Serial.print(" Y:"); Serial.println(y);

    bool isTilted = (dx > TILT_THRESHOLD || dy > TILT_THRESHOLD);
    Serial.println(isTilted ? "1" : "0");
  }
}