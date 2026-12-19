# Data Terrain

東京と富士山のオープンデータから描く、触って遊べる地形です。画面を押すと線が持ち上がり、離すと元の形に戻ります。線と点の表示を切り替えたり、高さを変えたりできます。

[作品を開く](https://udus122.github.io/data-terrain/) · [English](https://udus122.github.io/data-terrain/en/)

GitHub Pages への公開は Actions の「Publish Data Terrain」を main で手動実行します。push では公開されません。

Node.js 24 と npm を使います。

```sh
npm ci
npm run check
npm run build
npm run preview -- --host 127.0.0.1 --port 42874
```

日本語は /、英語は /en/。URL末尾の #density、#price、#elevation で指標を選択できます。東京 I は人口密度、東京 II は公示地価、富士山は標高を使います。

## データ

Queria から取得した集計値を src/lib に保存しています。各指標の SQL は画面のリンクから確認できます。更新時は北から南の順で結果の配列列だけを保存し、欠損は null のままにします。

- [国勢調査](https://www.e-stat.go.jp/gis)（総務省統計局、2020年）を加工。density.sql は東京中心部の約1kmメッシュの人口を球面上の概算面積で割ります。
- [不動産情報ライブラリ](https://www.reinfolib.mlit.go.jp/)（国土交通省、2026年地価公示）を加工。price.sql は同じ区画の標準地の価格を単純平均します。東京の両指標は tokyo.json の density と price に各17行27列を収録しています。調査年が異なり、同時点の比較ではありません。
- [国土数値情報](https://nlftp.mlit.go.jp/ksj/gml/datalist/KsjTmplt-G04-a.html)（国土交通省、標高・傾斜度3次メッシュ）を加工。elevation.sql の平均標高を fuji.json に33行55列で収録しています。

高さは指標ごとに調整しています。形を楽しむために曲線を補間し、欠損を底面に置いています。位置や数値の読み取りには適しません。

## デモ

npm pack で Astro 用コンポーネントとデータをひとまとめにできます。利用側では data-terrain/src/components/Terrain.astro に en と demo（作品ページのURL）を渡します。作品全体には同じパッケージの Page.astro を使います。en は英語表示の真偽値、alternate はもう一方の言語のURL、home は作者サイトのURLです。
