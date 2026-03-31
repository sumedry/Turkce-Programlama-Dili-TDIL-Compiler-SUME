# Türkçe Programlama Dili Tasarımı Proje Raporu

## 1. Kapak ve Giriş

*   **Dilin Adı:** TDIL (Türkçe Dili)
*   **Tasarım Felsefesi:** Bu dil, programlamaya yeni başlayan Türk öğrencilerin, İngilizce bariyerine takılmadan algoritma mantığını temelden kendi ana dillerinde kavrayabilmeleri amacıyla tasarlanmıştır. Hedef kitlesi çocuklar, programlamaya giriş yapan öğrenciler ve algoritma eğitimcileridir.
*   **Dilin Türü:** Derlenen (Compiled - kaynak kodu C diline çeviren transpiler yaklaşımı). Yapısal ve prosedürel (fonksiyonel destekli) bir dildir.

## 2. Sözdizimi ve Dil Bilgisi (Syntax & Grammar)

Bu bölüm dilin sözdizimsel kurallarını içermektedir:

*   **Anahtar Kelimeler (Keywords):**
    *   `eger` ... `ise` -> if
    *   `degilse eger` ... `ise` -> else if
    *   `degilse` -> else
    *   `dongu` ... `den` ... `e:` -> for döngüsü
    *   `islem` -> fonksiyon tanımlama
    *   `dondur` -> return (fonksiyondan değer döndürme)
    *   `son` -> blok sonu belirteci
    *   `bitir` -> program sonu
    *   `yaz` -> printf (ekrana yazdırma)
*   **Değişken Tanımlama:** Temelde iki tip veri kullanılmıştır. Veri tipleri Türkçe ifade edilir:
    *   `sayi`: Tam sayı (Integer) veri tipini tanımlar. Örn: `sayi x = 10`
    *   `yazi`: Metinsel (String) veri tipini tanımlar. Örn: `yazi mesaj = "Merhaba"`
*   **Operatörler:** C tabanlı matematiksel (+, -, *, /) ve atama operatörleri (=) doğrudan desteklenmekte ve kullanılabilmektedir.
*   **EBNF veya Gramer Kuralları:**
    *   `<Program> ::= <Ifadeler> "bitir"`
    *   `<Ifadeler> ::= <Atama> | <Kosul> | <Dongu> | <IslemTanimlama> | <Yazdirma>`
    *   `<Kosul> ::= "eger" <sart> "ise" <Ifadeler> ("degilse" <Ifadeler>)? "son"`

## 3. Derleyici / Yorumlayıcı Mimarisi (Compiler Architecture)

TDIL derleyicisi (`tdilc`) arka planda kodu analiz edip C diline dönüştürmek (transpile) üzerine bir mimari kullanır:

*   **Sözcük Analizi (Lexical Analysis/Scanner):** Yazılan TDIL kodu, satır satır okunur. Standart Regex (`std::regex`) desenleri kullanılarak dilin belirlediği kalıplar (tokenler) eşleştirilerek ayrıştırılır.
*   **Sözdizimi Analizi (Syntax Analysis/Parser):** Karmaşık bir Soyut Sözdizimi Ağacı (AST) yerine, regex gruplarından tek geçişli ayıklama yöntemiyle (top-down) çözümleme yapılır ve yapının doğruluğu parsing edilir.
*   **Anlamsal Analiz (Semantic Analysis):** Arka planda sembol tablosuna benzer basit bir veri yapısıyla (`env`) sistemde tanımlı `sayi` ve `yazi` için durum kontrolleri yönetilir.
*   **Kod Üretimi (Code Generation):** Türkçe komutlar analiz edildikten sonra, bu adımların karşılığı olan arka planda doğrudan C komutları üretilir (`#include <stdio.h>` vb.). Ardından derlenen bu kod çalıştırılabilir (executable) formata dönüşür.

## 4. Standart Kütüphane ve Girdi/Çıktı

*   **Ekrana Yazdırma:** `yaz` komutu kullanılır. Arka planda uyumlu bir şekilde `printf` e aktarılır. Hem tam sayı (`sayi`) hem string (`yazi`) otomatik algılanıp ekrana verilir. (Örn: `yaz "Merhaba Dünya"`).
*   **Kullanıcıdan Veri Alma:** Mevcut yapıda değişkene statik atamalar (`sayi x = 5`) kullanılmaktadır. Girdi/çıktı modülleri gelecek versiyonda `oku` fonskiyonuyla sağlanacaktır.
*   **Dahili Fonksiyonlar:** Arka planda hedef dönüştürücü C dili olduğu için her türlü aritmetik ifade formülü ve parantez önceliği hesaplaması yerleşiktir.

## 5. Örnek Kod Uygulamaları

Dilin gerçekte nasıl çalıştığını gösteren uygulama örnekleri:

*   **Merhaba Dünya:**
    ```text
    yazi msg = "Merhaba Dunya"
    yaz msg
    bitir
    ```

*   **Hesap Makinesi/Döngü Yapısı:**
    ```text
    sayi toplam = 0
    dongu i = 1 den 10 a:
        toplam = toplam + i
    son
    yaz "Toplam Deger:"
    yaz toplam
    bitir
    ```

*   **Faktoriyel/Fonksiyon (Fibonacci vd.):**
    ```text
    islem Topla(sayi a, sayi b)
        sayi sonuc = a + b
        dondur sonuc
    son
    
    sayi x = 5
    sayi y = 10
    sayi s = Topla(x, y)
    yaz s
    bitir
    ```

## 6. Geliştirme Ortamı ve Araçlar

*   **Hangi dilde yazıldı?:** Derleyici modern C++ dili ile geliştirilmiştir. Ek olarak kullanıcıya arayüz sunan SUME IDE isimli özel geliştirme ortamına (+wxWidgets) sahiptir.
*   **Kullanılan kütüphaneler:** Dışarıdan hazır Lex/Yacc veya Flex/Bison bağımlı araçları **kullanılmamıştır**. Tamamen özgün olarak geliştirilmiş, lexical analiz C++'ın standart `std::regex` kütüphanesi yapılandırılarak yazılmıştır.

## 7. Hata Yönetimi (Error Handling)

*   Kullanıcı dilde tanımlı olmayan kelimeler yazdığında veya blokları kapatmadığında derleyici bunu saptayarak işlemi böler.
*   Hata fırlatma aşamaları **bütünüyle Türkçedir** ve spesifik konum belirtir:
    *   Örn (Kod sonlanmadığında): `satir:sutun: error: dosya bitir komutu olmadan bitti.`
    *   Örn (Bilinmeyen kelimede): `satir:sutun: error: bilinmeyen komut: yazdir`
    *   Örn (İçi içe fonksiyonda): `hata: islem icinde islem tanimlanamaz.`

## 8. Sonuç ve Gelecek Çalışmalar

*   **Mevcut Kısıtlamalar:** Araç şu anda tek geçişli (single-pass) pattern matching yaklaşımıyla çalıştığı için Soyut Sözdizimi Ağacı (AST) oluşturamamaktadır. Gelişmiş objeler (Nesne yönelim) ve kapsam kısıtlamaları limitlidir.
*   **Gelecek Çalışmalar:** İlerleyen süreçte konsol üzerinden veri okumayı sağlayacak `oku()` özellikleri, liste/dizi değişken türleri (arrays) entegrasyonu ve SUME IDE'de renklendirme dinamiklerinin artırılması hedeflenmektedir.

## 9. Kaynakça
*   C++ STL Referans Kütüphanesi
*   Compiler Design & Transpiler (Source-to-Source) Yaklaşımları
