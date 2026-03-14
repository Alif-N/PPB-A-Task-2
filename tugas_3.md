# Laporan Analisis Struktur Widget pada Aplikasi Flutter

Laporan ini membahas struktur antarmuka pengguna (User Interface / UI)
dari sebuah aplikasi Flutter sederhana. Flutter menggunakan pendekatan
**Declarative UI**, yaitu tampilan aplikasi dibangun melalui kumpulan
*widget* yang tersusun dalam sebuah struktur hierarki yang disebut
**Widget Tree**.

Dalam analisis ini, widget yang digunakan dikelompokkan berdasarkan
fungsinya, yaitu: 
1. Root / Structural Widgets
2. Layout Widgets 
3. Visual & Interactive Widgets 
4. State Management

------------------------------------------------------------------------

# 1. Analisis Root dan Structural Widgets

Widget dalam kategori ini berfungsi sebagai kerangka utama aplikasi dan
mengatur konfigurasi global.

## a. MaterialApp

**Fungsi**

`MaterialApp` merupakan widget utama yang menjadi akar (*root*) dari
aplikasi Flutter berbasis **Material Design**. Widget ini bertanggung
jawab untuk mengatur konfigurasi global seperti tema, judul aplikasi,
serta halaman awal.

**Implementasi pada kode**

Pada aplikasi ini, `MaterialApp` digunakan untuk:

-   Menentukan judul aplikasi
-   Mengatur tema menggunakan `ThemeData`
-   Mengaktifkan Material 3
-   Menentukan halaman utama aplikasi yaitu `RowColumnPage`

``` dart
return MaterialApp(
  title: 'Flutter Demo',
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    useMaterial3: true,
  ),
  home: const RowColumnPage(),
);
```

------------------------------------------------------------------------

## b. Scaffold

**Fungsi**

`Scaffold` menyediakan struktur dasar untuk halaman aplikasi berbasis
Material Design. Widget ini mempermudah pengaturan elemen utama seperti:

-   AppBar
-   Body
-   FloatingActionButton
-   Drawer

**Implementasi pada kode**

Pada aplikasi ini, `Scaffold` digunakan untuk membagi halaman menjadi
dua bagian utama:

-   **AppBar** di bagian atas sebagai header aplikasi
-   **Body** yang berisi konten utama

``` dart
return Scaffold(
  appBar: AppBar(...),
  body: Column(...),
);
```

------------------------------------------------------------------------

# 2. Analisis Layout dan Spacing Widgets

Widget dalam kategori ini bertugas mengatur posisi, ukuran, dan susunan
elemen UI.

## a. Column

**Fungsi**

`Column` digunakan untuk menampilkan beberapa widget secara **vertikal
dari atas ke bawah**.

**Implementasi**

Pada aplikasi ini, `Column` digunakan sebagai layout utama di dalam
`body`. Widget ini menyusun beberapa komponen UI seperti:

-   gambar
-   teks deskripsi
-   kategori ikon
-   counter

Selain itu `Column` juga digunakan di dalam `Row` untuk menyusun **ikon
di atas teks kategori**.

``` dart
body: Column(
  crossAxisAlignment: CrossAxisAlignment.center,
  mainAxisAlignment: MainAxisAlignment.center,
  children: <Widget>[ ... ],
)
```

------------------------------------------------------------------------

## b. Row

**Fungsi**

`Row` menampilkan widget anak secara **horizontal dari kiri ke kanan**.

**Implementasi**

Pada kode ini, `Row` digunakan untuk:

1.  Menyusun **kategori ikon** secara horizontal
2.  Menyusun **teks dan tombol counter**

``` dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: <Widget>[ ... ],
)
```

Penggunaan `spaceEvenly` membuat jarak antar widget menjadi merata.

------------------------------------------------------------------------

## c. Container

**Fungsi**

`Container` merupakan widget serbaguna yang dapat digunakan untuk:

-   memberikan warna latar
-   mengatur margin dan padding
-   mengatur ukuran
-   membungkus widget lain

**Implementasi**

Dalam aplikasi ini `Container` digunakan untuk membedakan setiap blok UI
seperti:

-   area gambar
-   area teks
-   area kategori
-   area counter

Properti yang digunakan antara lain:

-   margin
-   padding
-   color
-   width

``` dart
Container(
  width: MediaQuery.of(context).size.width,
  margin: EdgeInsets.fromLTRB(20.0, 5.0, 20.0, 10.0),
  padding: EdgeInsets.all(20.0),
  color: Colors.pink[200],
  child: Text('What image is that'),
)
```

------------------------------------------------------------------------

## d. Center

**Fungsi**

`Center` digunakan untuk menempatkan widget anak tepat di tengah area
yang tersedia.

**Implementasi**

Widget ini digunakan untuk memastikan gambar berada di tengah container.

``` dart
child: Center(
  child: Image.network(...),
)
```

------------------------------------------------------------------------

## e. AspectRatio

**Fungsi**

`AspectRatio` digunakan untuk menjaga **rasio panjang dan lebar** suatu
widget.

**Implementasi**

Dalam kode ini `AspectRatio` diberi nilai **1.0**, sehingga container
pembungkus gambar selalu berbentuk **persegi**.

``` dart
AspectRatio(
  aspectRatio: 1.0,
  child: Container(...)
)
```

------------------------------------------------------------------------

## f. MediaQuery

**Fungsi**

`MediaQuery` digunakan untuk mendapatkan informasi ukuran layar
perangkat.

**Implementasi**

Digunakan untuk membuat lebar container mengikuti lebar layar.

``` dart
MediaQuery.of(context).size.width
```

Pada kode juga terdapat variabel:

``` dart
double screenWidth
double screenHeight
```

yang sebenarnya tidak digunakan sehingga dapat dianggap sebagai kode
yang tidak diperlukan.

------------------------------------------------------------------------

# 3. Analisis Visual dan Interaksi Widget

Widget dalam kategori ini merupakan elemen yang langsung terlihat dan
digunakan oleh pengguna.

## a. AppBar

**Fungsi**

`AppBar` merupakan bar navigasi yang berada di bagian atas aplikasi.

**Implementasi**

``` dart
appBar: AppBar(
  title: const Text('My First App'),
  backgroundColor: Colors.orange[200],
  centerTitle: true,
)
```

------------------------------------------------------------------------

## b. Image.network

**Fungsi**

`Image.network` digunakan untuk menampilkan gambar dari internet.

**Implementasi**

``` dart
Image.network(
  'https://picsum.photos/200',
  fit: BoxFit.cover,
)
```

------------------------------------------------------------------------

## c. Icon dan IconButton

**Fungsi**

-   `Icon` menampilkan simbol Material Icons
-   `IconButton` memungkinkan ikon menjadi tombol yang bisa ditekan

**Implementasi**

``` dart
IconButton(
  onPressed: _incrementCounter,
  icon: Icon(Icons.add),
)
```

------------------------------------------------------------------------

## d. Text

**Fungsi**

Widget `Text` digunakan untuk menampilkan teks ke layar.

Contoh:

``` dart
Text("Counter here: $_counter")
```

------------------------------------------------------------------------

# 4. Analisis State Management

Flutter membedakan widget berdasarkan apakah data di dalamnya dapat
berubah atau tidak.

## a. StatelessWidget

Digunakan untuk widget yang tidak memiliki state yang berubah.

Pada kode ini:

-   `MyApp`
-   `RowColumnPage`

``` dart
class RowColumnPage extends StatelessWidget
```

------------------------------------------------------------------------

## b. StatefulWidget

Digunakan untuk widget yang memiliki data yang dapat berubah.

Pada aplikasi ini widget tersebut adalah **CounterCard**.

Variabel state:

``` dart
int _counter = 0;
```

Perubahan state:

``` dart
void _incrementCounter() {
  setState(() {
    _counter++;
  });
}
```

Pemanggilan `setState()` akan membuat widget **CounterCard** dibangun
ulang sehingga nilai counter pada layar diperbarui.

------------------------------------------------------------------------

# 5. Kesimpulan

Aplikasi ini telah menerapkan konsep dasar pengembangan antarmuka
Flutter dengan baik melalui penggunaan berbagai jenis widget yang
tersusun dalam struktur widget tree.

Layout aplikasi dibangun menggunakan kombinasi `Column` dan `Row`
sehingga elemen UI dapat tersusun secara vertikal dan horizontal dengan
rapi. Widget seperti `Container`, `AspectRatio`, dan `MediaQuery`
membantu dalam pengaturan ukuran serta tampilan agar lebih fleksibel
terhadap berbagai ukuran layar.

Selain itu, pemisahan antara `StatelessWidget` dan `StatefulWidget`
membuat pengelolaan state menjadi lebih efisien. Hanya bagian
`CounterCard` yang perlu diperbarui ketika nilai counter berubah,
sehingga tidak perlu melakukan *rebuild* pada seluruh halaman aplikasi.
