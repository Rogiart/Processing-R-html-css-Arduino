// ============================================================
//  椿の水やり - Processing スケッチ (MP4版 / おみくじ方式)
//  ※ Sound ライブラリを一時無効化したデバッグ版
// ============================================================

import processing.serial.*;
import processing.video.*;
// import processing.sound.*;  // 一時無効化

// ===== ここを状況に合わせて変更する =====
final int     SERIAL_PORT_INDEX = 4;
final boolean DEBUG_MODE        = false;
final float   TILT_HOLD_SEC     = 5.0;

final String[] VIDEO_FILES = {
  "full_bloom.mp4",
  "70per_bloom.mp4",
  "20per_bloom.mp4"
};

final String SOUND_FILE = "water.mp3";
final String POUR_FILE  = "pour.mp4";
// ========================================

final int BAUD_RATE = 9600;

Serial    port;
Movie     movie;
Movie     pourMovie;
// SoundFile waterSound;  // 一時無効化

boolean isWatering    = false;
boolean wasWatering   = false;
boolean movieReady    = false;
boolean pourReady     = false;
boolean pourStopped   = true;

int   state        = 0;
float tiltTimer    = 0;
int   currentVideo = 0;

// ---- 初期化 ------------------------------------------------
void setup() {
  size(1280, 720);
  frameRate(30);
  textFont(createFont("MS Gothic", 14));

  println("=== 利用可能なシリアルポート ===");
  String[] ports = Serial.list();
  for (int i = 0; i < ports.length; i++) {
    println("[" + i + "] " + ports[i]);
  }
  println("================================");

  if (ports.length > 0) {
    port = new Serial(this, ports[SERIAL_PORT_INDEX], BAUD_RATE);
    port.bufferUntil('\n');
    println("接続しました: " + ports[SERIAL_PORT_INDEX]);
  } else {
    println("⚠ シリアルポートが見つかりません。");
  }

  if (!DEBUG_MODE) {
    loadVideo(0);
    pourMovie = new Movie(this, POUR_FILE);
    pourMovie.play();
    println("注ぎ動画読み込み完了: " + POUR_FILE);
  }

  // waterSound = new SoundFile(this, SOUND_FILE);  // 一時無効化
  // println("音声読み込み完了: " + SOUND_FILE);
}

// ---- 動画を読み込む (おみくじ用) ---------------------------
void loadVideo(int index) {
  if (movie != null) {
    movie.stop();
    movie = null;
  }
  movieReady   = false;
  currentVideo = index;
  movie = new Movie(this, VIDEO_FILES[index]);
  movie.play();
  println("動画読み込み: " + VIDEO_FILES[index]);
}

// ---- Movie フレーム更新コールバック ------------------------
void movieEvent(Movie m) {
  m.read();
  if (movie != null && m == movie)         movieReady = true;
  if (pourMovie != null && m == pourMovie) pourReady  = true;
}

// ---- シリアルデータ受信 ------------------------------------
void serialEvent(Serial p) {
  String raw = trim(p.readStringUntil('\n'));
  if (raw == null) return;
  if      (raw.equals("1")) isWatering = true;
  else if (raw.equals("0")) isWatering = false;
}

// ---- メインループ ------------------------------------------
void draw() {
  background(0);

  // ---- 水音の制御 (一時無効化) ----
  // if (isWatering && !wasWatering) { waterSound.loop(); }
  // if (!isWatering && wasWatering) { waterSound.stop(); }
  wasWatering = isWatering;

  float dt = 1.0 / frameRate;

  // ---- 状態更新 ----
  if (state == 0) {
    if (movieReady && movie != null) {
      movie.pause();
      movie.jump(0);
    }

    if (pourReady && pourMovie != null && pourStopped) {
      pourMovie.pause();
      pourMovie.jump(0);
    }

    if (isWatering) {
      if (pourStopped && pourReady && pourMovie != null) {
        float pourSpeed = pourMovie.duration() / TILT_HOLD_SEC;
        pourMovie.jump(0);
        pourMovie.play();
        pourMovie.speed(pourSpeed);
        pourStopped = false;
        println("注ぎ動画再生開始 speed=" + nf(pourSpeed, 0, 2));
      }

      tiltTimer += dt;
      if (tiltTimer >= TILT_HOLD_SEC) {
        int next = int(random(VIDEO_FILES.length));
        println("おみくじ結果: " + VIDEO_FILES[next]);

        if (pourMovie != null) {
          pourMovie.pause();
          pourMovie.jump(0);
          pourStopped = true;
        }

        loadVideo(next);
        state     = 1;
        tiltTimer = 0;
      }

    } else {
      if (!pourStopped && pourMovie != null) {
        pourMovie.pause();
        pourMovie.jump(0);
        pourStopped = true;
      }
      tiltTimer = 0;
    }

  } else if (state == 1) {
    if (movie != null && movieReady) {
      if (movie.time() >= movie.duration() - 0.1) {
        state     = 0;
        tiltTimer = 0;
        movie.pause();
        movie.jump(0);
        if (pourMovie != null) {
          pourMovie.jump(0);
          pourMovie.play();
          pourStopped = false;
        }
        println("再生完了 → 待機に戻る");
      }
    }
  }

  // ---- 描画 ----
  if (state == 0) {
    drawPourOverlay();
  } else {
    if (DEBUG_MODE || movie == null) {
      drawDebugView();
    } else {
      drawMovie();
    }
  }

  drawHUD();
}

// ---- おみくじ動画描画 --------------------------------------
void drawMovie() {
  if (!movieReady) {
    fill(30); noStroke(); rect(0, 0, width, height);
    fill(255); textAlign(CENTER); textSize(16);
    text("動画を読み込み中...", width/2, height/2);
    return;
  }
  if (movie.width > 0 && movie.height > 0) {
    image(movie, 0, 0, width, height);
  }
}

// ---- 注ぎ動画 (全画面) -------------------------------------
void drawPourOverlay() {
  if (!pourReady || pourMovie == null) {
    fill(30); noStroke(); rect(0, 0, width, height);
    return;
  }
  if (pourMovie.width > 0 && pourMovie.height > 0) {
    image(pourMovie, 0, 0, width, height);
  }
}

// ---- デバッグ用ビジュアル ----------------------------------
void drawDebugView() {
  background(10, 5, 20);
  float p = constrain(tiltTimer / TILT_HOLD_SEC, 0, 1);

  noStroke(); fill(255, 255, 255, 30);
  rect(width/2 - 150, height/2 - 10, 300, 20, 4);
  fill(100, 220, 150, 60);
  rect(width/2 - 150, height/2 - 10, 300 * p, 20, 4);

  fill(255); textAlign(CENTER); textSize(14);
  text(state == 0 ? "待機中 - じょうろを傾けてください" : "再生中: " + VIDEO_FILES[currentVideo],
       width/2, height/2 + 50);
}

// ---- HUD ---------------------------------------------------
void drawHUD() {
  int barX = 40, barY = height - 50, barW = 300, barH = 16;

  if (state == 0 && isWatering) {
    float p = constrain(tiltTimer / TILT_HOLD_SEC, 0, 1);

    noStroke(); fill(255, 255, 255, 40);
    rect(barX, barY, barW, barH, 8);
    fill(100, 220, 150, 200);
    rect(barX, barY, barW * p, barH, 8);

    fill(255); textSize(13); textAlign(LEFT);
    text("ためる: " + nf(p * 100, 0, 0) + "%", barX, barY - 8);

    fill(100, 220, 150);
    ellipse(barX + barW + 24, barY + barH/2, 12, 12);
    fill(255);
    text("傾け中", barX + barW + 36, barY + barH/2 + 5);

  } else if (state == 1 && movie != null && movieReady) {
    float p = constrain(movie.time() / movie.duration(), 0, 1);

    noStroke(); fill(255, 255, 255, 40);
    rect(barX, barY, barW, barH, 8);
    fill(100, 180, 255, 200);
    rect(barX, barY, barW * p, barH, 8);

    fill(255); textSize(13); textAlign(LEFT);
    text("再生中: " + nf(p * 100, 0, 0) + "%", barX, barY - 8);
  }
}

// ---- キーボードショートカット (開発用) ----------------------
void keyPressed() {
  if (key == 'r' || key == 'R') {
    state       = 0;
    tiltTimer   = 0;
    pourStopped = true;
    wasWatering = false;
    // waterSound.stop();  // 一時無効化
    if (movie     != null) { movie.pause();     movie.jump(0); }
    if (pourMovie != null) { pourMovie.pause(); pourMovie.jump(0); }
    println("リセット");
  }
  if (key == 'd' || key == 'D') {
    isWatering = !isWatering;
    println("デバッグ傾き: " + (isWatering ? "ON" : "OFF"));
  }
}
