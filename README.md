# robos1

# wordcounterコマンド
![test](https://github.com/toraya33/robos1/actions/workflows/test.yml/badge.svg)

- 標準入力から読み込んだ文字数を出力してくれる。全角、半角のスペースはカウントされない。
アルファベット、平仮名、片仮名、漢字をカウントできる。

##インストール方法
- GitHubからリポジトリをクローンします。
```bash
$ git clone https://github.com/toraya33/robos1.git
```

## 使い方
- 以下のコマンドを実行します。（例）
```bash
$ echo "Hello World" | python3 ./wordcounter
10
```

## テスト方法
- 以下のコマンドでテストを実行します。
```bash
$ bash test.bash
OK
```
## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Toranosuke Hijiya

