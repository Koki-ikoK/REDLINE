# REDLINE // Workout Management App

**REDLINE** は、ワークアウトの成果を「音」と「映像」で演出する筋トレ記録アプリです。

単なる数字の記録に留まらず、レーシングマシンのような高揚感を提供します。データは端末内に保存され、外部サーバーとは通信しません。

## Key Features

### 1. Cockpit Style Workout Log
シフト操作やメーターを模したUIで、重量・回数・タイムを記録。過去の記録はカレンダーと累計データで振り返れます。

### 2. HUD Style Sharing
自分のトレーニング成果を、リッチなHUD（ヘッドアップディスプレイ）デザインで1枚の画像として動的に生成。内蔵カメラでの自撮りや、お気に入りのスタイルを選択して、iOSの共有シートから保存・共有できます。

### 3. High-Performance Architecture
- **SwiftData**: Apple最新のフレームワークを用いた高速なローカルデータ管理。
- **AVFoundation**: エンジン音のSE再生やカスタムカメラ制御による没入感のある体験。

## Tech Stack

| Category | Technology |
| :--- | :--- |
| **Language** | Swift 5.10+ (Concurrency) |
| **Framework** | SwiftUI |
| **Local DB** | SwiftData |
| **Media** | AVFoundation, ImageRenderer |
| **Architecture** | MVVM + Feature-based Directory Structure |

## Setup

Xcodeで `KDIX.bulk.xcodeproj` を開き、実機またはシミュレーターを選択して実行してください。

効果音ファイルはリポジトリに含めていません（なくても動作します）。音を鳴らす場合は、以下の名前のmp3を `KDIX.bulk/Resources/Sounds/` に置いてください。

`engine` / `engine_base` / `shift_up` / `rev_match` / `Squeal` / `SocketWrench`

---

*Developed by Koki*
