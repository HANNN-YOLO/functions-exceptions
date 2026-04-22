// tahap function
/* titik awalnya 
/*
tipe function ada 2 yaitu tipe void dengann dynamic. sebuah fungsi diberikan sebuah parameter dalam kurung sama buka kurung awal
seperti tipe_fungsi nama_fungsi (){
  isi yang dijalankan
}

di dalam function ada 2 jenis function
yang pertama void. void ini tidak bisa memberikan hasil yang di olah function tersebut ke function lain di karenakan void hanya proses untuk dirinya sendiri
yang kedua yaitu yaitu versi dynamic atau tidak menggunakan tipe fungsi seperti halnya nama fungsinya saja yang kita inisiasis tanpa ada tipe fungsinya
dan tipe kedua sama seperti void yaitu bisa di panggil fungsi nya jadi bisa ter urut dan bisa mengembalikkan hasil function tersebut ke fuction yang memanggil function dynamic tersebut


di dalam funtion memiliki sebuah parameter atau argumen
argumen ini terbagi jadi 2 yaitu positional argumen dengan name argument
function positional argument sangat sensitif bila kita tidak mengatur secara urut maka akan ada eror dikarenakan tipe datanya yang tidak sesuai dengan inputan yang dimasukkan
dengan menggunakan name argument walaupun di parameter lebih hard dikerjakan karena efek non null tapi pada saat melakukan pemanggilan 
function name argument memiliki kelebihan yang dimana urutan argument 
tidak di pedulikan di karenakan masing masing memiliki value otomatis kita bisa atur secara bebas dan tanpa adanya eror karena fleksibel nya

di dalam funtion ada memiliki model seperti tipe_function nama_function(parameter){isinya}
nah di dalam parameter ada 1 jenis yaitu optional parameter yang bisa di kombinasikan dengan name argument dengan positional argument
optional parameter memiliki sebuah paramater yang unik dimana dari sebuah variabel jika ada beberapa yang tidak memiliki value dan sudah di inisiasi bahwa jika ada dan tidak adanya variabel tersebut
maka secara lansung function optional parameter akan tetap jalan meskipun dari variabel tersebut tidak memiliki valuenya
di dalam optional paramater ini memiliki bentuk yang berbeda beda tergauntung jenis function
jika function positional argument pastinya dia akan menggunakan [] dan jangan lupa dengan menggunakan tanda ? dikarenakan dart sangat anti dengan null
jika function name argument sudah pasti di dalam parameter nya menggunakan {} dikarenakan setiap variabel harus ada required menandakan bahwa harus ada isi dari tipe variabel dengan variabel yang sudah ditentukan
jadi dengan hanya menggunakan ? dan tanpa menggunakan required pun akan tetap jalan
*/
void main() {
  // num a = 32;
  // num b = 10.5;

  print("hasil penjumlahan");
  // name argument
  num angka = pemjumlahanmapping(b: 50, a: 39);
  num angka2 = pemjumlahanpositional(39, 50);
  num angka3 = pengurangan_optional_positional(30, 15);
  num angka4 = pengurangan_optional_name(a: 100, b: 50);

  print("name argument ke pernjumlahan : $angka");
  print("positional argument ke penjumlahan : $angka2");
  print("optional argument + positional argument : $angka3");
  print("optional argument + name argument : $angka4");
  print("===============================================");

  print("bagian perkalian");
  num hasil1 = perkalian(10, 20);
  num hasil2 = perkalian(30, 50);
  num hasil3 = perkalian(15.5, 2);
  // int nomor = keberapakali();

  print("perkalian: $hasil1");
  print("perkalian: $hasil2");
  print("perkalian: $hasil3");
  print("==========================================");

  print("bagian pembagian");
  pembagian(10, 20);
  pembagian(30, 50);
  pembagian(15.5, 2);
}

perkalian(num a, num b) {
  var hasil = a * b;
  return hasil;
  // print("perkalian: $hasil");
}

// name argument
num pemjumlahanmapping({required num a, required num b}) {
  var hasil = a + b;
  return hasil;
}

// positional argument
num pemjumlahanpositional(num a, num b) {
  num hasil = a + b;
  return hasil;
}

void pembagian(num a, num b) {
  print("pembagian: ${a / b}");
}

// optional parameter + positional argument
num pengurangan_optional_positional(num a, num b, [num? c]) {
  num hasil;
  if (c != null) {
    hasil = a - b - c;
  } else {
    hasil = a - b;
  }
  return hasil;
}

// optional parameter + name argument
num pengurangan_optional_name({required num a, required num b, num? c}) {
  num hasil;
  if (c != null) {
    hasil = a - b - c;
  } else {
    hasil = a - b;
  }
  return hasil;
}

// keberapakali() {
//   int i = 0;
//   i++;
//   return i;

// }
titik akhirnya*/

// tahap exceptions
/*
di dalam exception memiliki sebuah model yaitu try - catch atau try - catch - finally
di dalam blok try akan melakukan eksekusi codingan
sementara catch akan mendapatkan apabila ada error maka aka eror ini kita bisa kembalikan ke dalam function yang memanggil try - catch
finally adalah sebuah akhir yang dimana jika ada yang mengalami eror di catch maka tetap jalan dan begitu juga di try ny jika bisa jalan maka finally pun bisa jalan
*/
void main() {
  var angka1 = pembagian(a: 4, b: 0);

  print("pembagian : $angka1");
}

pembagian({required num a, required num b}) {
  try {
    num hasil = a ~/ b;
    return hasil;
  } catch (e, stacktrace) {
    // print(e);
    return stacktrace;
  } finally {
    print("yo");
  }
}
