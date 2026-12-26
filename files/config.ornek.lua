--[[ ==========================================================================

    BU DOSYA SADECE REFERANSTIR - DUZENLEMEYIN.

    Anti-cheat bu dosyayi OKUMAZ. Ayarlariniz her zaman config.lua
    dosyasindadir; burasi yalnizca guncel ayar listesini ve aciklamalarini
    gostermek icin durur ve her guncellemede otomatik tazelenir.

    Sunucu konsolunda "config.lua dosyanizda su yeni ayarlar yok" satirini
    gorurseniz, ilgili ayari buradan kopyalayip kendi config.lua dosyaniza
    ekleyebilirsiniz.

========================================================================== ]]
--[[ ==========================================================================

    Amcaoglu Scripting — Anti-Cheat
    Destek: https://discord.gg/amcaoglu veya https://discord.gg/KNa4ugsP5P

    BU DOSYA NE İŞE YARAR?
    ----------------------
    Anti-cheat'i sunucunuza göre ayarladığınız tek dosya budur.
    Başka hiçbir dosyaya dokunmanız gerekmez.

    NASIL DÜZENLERİM?
    -----------------
      true  yazarsanız = AÇIK    (evet)
      false yazarsanız = KAPALI  (hayır)

      • Satır sonundaki virgülleri  ,  silmeyin.
      • Tırnak içindeki  "..."  yazıyı değiştirebilirsiniz,
        ama tırnakların kendisini silmeyin.

    Yanlış bir şey yazarsanız hiçbir şey bozulmaz: o ayar fabrika değerine
    döner, koruma çalışmaya devam eder ve sunucu konsoluna hangi satırda
    sorun olduğunu yazar.


    DEĞİŞİKLİK YAPTIKTAN SONRA
    --------------------------
    Dosyayı kaydedin, sunucu konsoluna şunu yazın:

        restart amcaoglu_anticheat

    Oyuncular sunucudayken yapabilirsiniz, kimse atılmaz.


    TAKILIRSANIZ
    ------------
    Aşağıda birkaç yerde "bilmiyorsanız boş bırakın" yazıyor.
    Gerçekten öyle: boş bıraktığınızda anti-cheat yine çalışır, sadece o
    özellik devre dışı kalır. Emin olmadığınız hiçbir şeyi doldurmayın,
    Discord'dan bize sorun.

========================================================================== ]]

ACAyarlar = {

    -- ======================================================================
    --  1) HANGİ KORUMALAR AÇIK OLSUN?
    --
    --     Hepsini açık bırakmanız önerilir. Bir koruma sunucunuzda soruna
    --     yol açıyorsa false yapın ve bize haber verin.
    -- ======================================================================

    -- Oyuncu silahla nişan alırken normalden hızlı koşuyor mu?
    -- İzinsiz jetpack kullanımını da bu koruma yakalar.
    hareketKorumasi = true,

    -- Araç normalden hızlı gidiyor mu, motoru kapalıyken hareket ediyor mu,
    -- aracın canı kendiliğinden doluyor mu, izinsiz nitro takılmış mı?
    aracKorumasi = true,

    -- Aracin handling dosyasinda tanimli son hizini uzun sure asmasini engeller.
    -- Ozel araclarin maxVelocity degeri yuksekse kendi handling degeri esas alinir.
    aracHizKorumasi = true,

    -- Fizik disi ani/surekli hizlanmayi da ayri olarak engeller.
    aracHizlanmaKorumasi = true,
    aracMaksimumHizlanma = 180, -- km/sa / saniye

    -- Oyuncunun canı veya zırhı kendiliğinden doluyor mu?
    -- (Ölmezlik hilesi, can basma)
    canKorumasi = true,

    -- Silahla ilgili hileler:
    --   • Ateş etmediği halde karşısındakine hasar veriyor mu?
    --     (İmkânsız vuruşlar, aimbot izleri)
    --   • Silahın kaldıramayacağı hızda ateş ediyor mu? (rapid fire)
    --   • Mermisi hiç azalmıyor mu? (sonsuz mermi)
    --   • Üzerinde olmayan bir silahla ateş ediyor mu?
    silahKorumasi = true,

    -- Yukarıdaki silah korumasının alt denetimleri. silahKorumasi=false ise
    -- bu üç ayar da çalışmaz; yalnız sorun araştırırken tek tek kapatın.
    rapidFireKorumasi = true,
    sonsuzMermiKorumasi = true,
    silahSahiplikKorumasi = true,

    -- Oyuncu, elinde olmayan bir silahla bomba veya roket projectile'i yaratıyor mu?
    -- Sunucudaki herkesi çökertmek için bozuk patlama paketi gönderiyor mu?
    -- Uzaktan patlama yaratıyor mu, patlama yağmuru yapıyor mu?
    --
    -- Bu koruma bozuk paketi RAPOR ETMEKLE KALMAZ, oyuna girmeden iptal eder
    -- ve silahı olmayan oyuncunun projectile paketini ilk denemede engeller.
    -- Her patlamanın gerçek bir kaynağı olmalıdır: atılmış bir bomba/roket,
    -- tank atışı, patlayan araç veya sunucu script'i. Kaynağı olmayan patlama
    -- diğer oyunculara gönderilmeden engellenir; ısrar eden oyuncu atılır.
    -- Oyuncunun kullanmadığı bir aracı uzaktan patlatması da engellenir.
    -- Hasarlı uçakların doğal patlamaları hile sayılmaz.
    -- Normal el bombası, roket ve satchel kullanımı etkilenmez. Hunter,
    -- Rhino ve Hydra kullanan oyuncular da etkilenmez.
    patlamaKorumasi = true,

    -- Oyuncu, başkalarını hileyle yakıyor mu?
    -- Kendini hasarsız yanıyor gösterip çevresini tutuşturan oyuncu
    -- söndürülür, ısrar ederse atılır. Kaynağı olmayan ateşten yanan
    -- kurban da söndürülür. Molotof, alev silahı ve yangın scriptleri
    -- etkilenmez.
    yakmaKorumasi = true,

    -- Birden fazla oyuncunun mermisi isabet ettiği halde hasar almayan oyuncunun
    -- canını sunucu kısa süre 4 düşürür. Can kendiliğinden eski değere dönerse
    -- ölümsüzlük hilesidir. Güvenli bölge scriptleri bu sınamadan geçer.
    godmodeKorumasi = true,

    -- Uzaktaki aracı römork gibi kendine çekmeyi, uzaktan veya kilitli araca
    -- binmeyi engeller.
    aracEtkilesimKorumasi = true,

    -- Yaya hız ve havaya yükselme hilesini sunucudaki konuma göre ölçer,
    -- oyuncuyu geri alır.
    yayaHizKorumasi = true,

    -- Uçan otomobil hilesini yakalar. aircars/hovercars açıksa kendiliğinden susar.
    ucanAracKorumasi = true,

    -- Oyuncu, çevresindeki insanları oyundan attırıyor (crash) mu?
    -- Bozuk atış paketi gönderenler yakalanır; oyunun hiç göstermediği
    -- paketlerle çökertenler ise "her çökmede orada olan kişi" mantığıyla
    -- bulunur. Tek olayda kimse cezalandırılmaz, sunucu geneli bir kesinti
    -- olduğunda da kimse suçlanmaz.
    cokmeKorumasi = true,

    -- Oyuncu, sunucudaki kendi bilgilerini (para, seviye, yetki gibi)
    -- kendi bilgisayarından değiştirmeye çalışıyor mu?
    -- Hangi bilgilerin korunacağını 6. bölümde belirleyeceksiniz.
    -- Yetki, kimlik ve para anahtarları bu ayardan bağımsız olarak daima
    -- server otoritesindedir. Bu ayar ayrıca öğrenilen diğer server
    -- anahtarlarını da istemci yazımına karşı korur.
    elementDataKorumasi = true,

    -- Hangi verinin korunacağını koruma KENDİSİ öğrensin mi?
    --
    -- Açıkken anti-cheat, server tarafında yazılan her elementData
    -- anahtarını izler. Bir anahtar yalnızca server tarafından yazılıyorsa
    -- otomatik olarak korumaya alınır; o anahtara client'tan gelen her
    -- değişiklik geri alınır. Liste tutmanız gerekmez.
    --
    -- Yanlış pozitif freni var: bir anahtara 3 farklı oyuncudan yazım
    -- gelirse bu meşru client kullanımı kabul edilir ve koruma kaldırılır.
    -- Yani kendi client kodunuz sessizce bozulmaz.
    --
    -- Bu ayar, aşağıdaki korumaliOnEkler / korumaliAnahtarlar listelerinin
    -- yerine geçmez, onlara EK olarak çalışır. Elle yazdığınız anahtarlar
    -- her zaman korunur.
    --
    -- Öğrenilenlerin geri alınabilmesi için elementDataKorumasi da açık
    -- olmalıdır. Kapalıyken koruma yalnız öğrenir, müdahale etmez.
    otomatikVeriKorumasi = true,

    -- Yalnızca server'ın yazdığı elementData anahtarları.
    --
    -- BU LİSTEYİ DOLDURMANIZ GEREKMEZ. Anti-cheat her açılışta sunucudaki
    -- bütün resource'ların script'lerini kendisi okur; hangi anahtarın
    -- yalnız server tarafından yazıldığını otomatik bulur ve korumaya alır.
    -- Buraya yazdıklarınız bu otomatik listeye EK güvencedir.
    --
    -- Bu anahtarlara client'tan gelen değişiklik geri alınır. Ceza üretmez:
    -- aynı anahtara 3 farklı oyuncudan yazım gelirse meşru kullanım kabul
    -- edilir ve koruma kendiliğinden kalkar.
    sunucuVeriAnahtarlari = {
    },

    -- Oyuncu, anti-cheat'in kendi dosyasını kapatmaya çalışıyor mu?
    clientKorumasi = true,

    -- Sunucunuzun glitch ve özel dünya ayarları (quickreload, crouchbug,
    -- extraairresistance gibi) ARTIK EZİLMEZ: sizin script'leriniz ne
    -- ayarladıysa o geçerlidir. Hileyle client'ta açılan uçan araç, suda
    -- giden araç ve yüksek zıplama gibi durumlar sunucunun gerçek ayarına
    -- göre yine otomatik düzeltilir.
    --
    -- Bir değeri ZORLA sabit tutmak isterseniz buraya yazın. Boş bırakmak
    -- önerilir.
    -- Örnek:  zorunluGlitchDurumlari = { fastsprint = false },
    zorunluGlitchDurumlari = {
    },

    -- Örnek:  zorunluDunyaDurumlari = { aircars = false, hovercars = false },
    zorunluDunyaDurumlari = {
    },

    -- Oyuncu, oyuna dışarıdan hile kodu sokuyor mu?
    -- (Çalışması için üstteki clientKorumasi açık olmalı.)
    --
    -- Bir resource'un meta.xml'inde <script> olarak tanımlı OLMAYAN bir
    -- dosyadan çalışan kod hile sayılır ve oyuncu atılır. Client
    -- script'lerinizi <file> ile gönderip loadstring ile çalıştırmayın;
    -- <script src="..." type="client" /> olarak tanımlayın.
    injectorKorumasi = true,

    -- Hile yazilimi kodunu sunucunuzdaki bir resource'un ICINE sokup
    -- (loadstring ile) calistiriyor mu?
    --
    -- Anti-cheat açılışta her resource'u okur. Hiç loadstring/load kullanmayan
    -- bir resource'un içinde loadstring ile yüklenmiş kod çalışırsa bu hiledir.
    -- loadstring kullanan (DGS gibi), derlenmiş (.luac) veya okunamayan
    -- resource'lara dokunulmaz. Aynı resource'ta 3 farklı oyuncuda görülürse
    -- meşru sayılır ve o resource denetimden çıkar (yanlış atma olmaz).
    --   "otomatik" = yakalar ve atar (önerilen)
    --   "rapor"    = yalnız kayda yazar
    --   "kapali"   = çalışmaz
    dinamikKodKorumasi = "otomatik",

    -- Oyuncunun GTA klasöründe sahte dosya veya değiştirilmiş oyun
    -- dosyası var mı?
    -- Mod, ENB ve ozel model kullanan normal oyuncularda yanlis tespit
    -- uretebilecegi icin varsayilan kapalidir. Vanilla dosya zorunlulugu olan
    -- sunucular bilincli olarak true yapabilir.
    dosyaButunlugu = false,

    -- Aynı hileyi tekrar tekrar yapan oyuncu otomatik yasaklansın mı?
    -- (Süresini 3. bölümden ayarlarsınız.)
    tekrarSayaci = true,

    -- Oyuncu, sunucuya sahte bir SAYI göndermeye çalışıyor mu?
    --
    -- Bazı scriptler "kaç lira ödeneceğini" oyuncunun bilgisayarına sorar.
    -- Hileci oraya 0 yazarsa bedavaya alır. Bu koruma, her isteğe normalde
    -- hangi sayıların geldiğini KENDİSİ ÖĞRENİR ve dışına çıkanı yakalar.
    --
    -- Sizin bir şey yazmanız, liste tutmanız gerekmez. Koruma yeterince
    -- FARKLI oyuncudan örnek toplayana kadar sadece izler, sonra kendi
    -- kararını verir. Tek bir kişinin gönderdiği değer öğrenilmez; hileci
    -- kendi verisiyle sistemi kandıramaz.
    degerKorumasi = true,

    -- Client -> server event spam korumasi. AC her eventin normal hizini en az
    -- eventHizOgrenmeOyuncusu farkli serialdan kendisi ogrenir. Hizli silah
    -- degistirme, E/Q veya yogun UI eventleri ayri liste istemeden kendi normal
    -- zarflarina sahip olur.
    eventHizKorumasi = true,

    -- "otomatik" modda tek bir kisa tasma ceza veya rapor uretmez. Tasma ayri
    -- zaman pencerelerinde devam ederse yalniz fazla paketler dusurulur.
    -- "kapali" = devre disi, "rapor" = hic dusurme, "engelle" = ilk tasma.
    eventHizModu = "otomatik",

    -- Asagidaki ayarlar evente ozel degildir; tum sistemlere uygulanir.
    eventHizOgrenmeOyuncusu = 10,
    eventHizToleransYuzdesi = 100, -- normal tepenin ustune yuzde 100 pay
    eventHizAniPay = 4,            -- kisa paket yigilmalarina ek adet payi
    eventHizDogrulamaPenceresi = 2,
    eventHizOgrenmeOncesiTavan = 12,
    -- Oyuncunun tum eventleri icin saniyelik acil paket butcesi. Devam eden
    -- tasmada fazla paketler dusurulur; bu sayac oyuncuya kick/ban vermez.
    -- "rapor" modunda paket dusmez. Eski eventHizGenelTavan artik kullanilmaz.
    eventHizPaketTavani = 1000,

    -- /me gibi server komutlarının tek karede onlarca kez çalıştırılmasını
    -- engeller. Normal kullanım etkilenmez; aşırı taşmada oyuncu atılır.
    komutSpamKorumasi = true,

    -- EVENT GÜVENLİK DUVARI
    --
    -- Sunucunuzdaki script'lere HİÇ DOKUNMADAN, oyuncudan sunucuya giden her
    -- isteği (triggerServerEvent) sunucu tarafında denetler:
    --   • Başka oyuncunun adına istek gönderme (sahte source / parametre)
    --   • Sadece yetkililerin kullandığı istekleri yetkisiz tetikleme
    --   • Sunucuyu çökerten bozuk sayılar ve dev paketler
    -- Neyin normal olduğunu script'lerinizi okuyarak ve oyunculardan
    -- öğrenerek kendisi belirler; liste tutmanız gerekmez.
    eventGuvenlikDuvari = true,

    -- "otomatik" = şüpheli isteği engeller, kesinleşince cezalandırır.
    -- "rapor"    = hiçbir isteği engellemez, yalnız kayda yazar.
    -- "kapali"   = bu denetim çalışmaz.
    eventGuvenlikModu = "otomatik",

    -- TEHLİKELİ İŞLEM KORUMASI
    --
    -- Bir oyuncunun isteği sunucuda şu işlemlere yol açarsa işlemi ANINDA
    -- durdurur (script'iniz yetki kontrolünü unutmuş olsa bile):
    --   • SQL injection (veritabanına zararlı sorgu)
    --   • Oyuncunun gönderdiği metnin kod olarak çalıştırılması
    --   • Yetkisiz oyuncunun başkasını atması / yasaklaması
    --   • Başka oyuncu adına komut çalıştırma (executeCommandHandler)
    --   • ACL / yetki / hesap değişikliği, başkasına admin verisi yazma
    --   • Negatif fiyatla para kazanma, dosya yolu kaçırma
    tehlikeliIslemKorumasi = true,

    -- Anti-cheat açılışta sunucudaki script'leri okuyarak kendini
    -- yapılandırsın mı? (Hangi verinin meşru, hangi isteğin kime ait
    -- olduğunu buradan öğrenir.) Kapatmanız önerilmez.
    kaynakTaramasi = true,

    -- Buyuk ve maksimum korumali client dosyalari icin guvenli baslangic
    -- penceresi (saniye). Sureyi client belirlemez; hileci sahte "yukleniyor"
    -- mesaji gondererek uzatamaz.
    clientBaslangicBeklemeSuresi = 600,

    -- Asagidaki uc ayar yalniz eski (1.x) kurulumdan kalan transport
    -- entegrasyonu olan sunucularda kullanilir. Yeni kurulumda etkisizdir.
    transportElSikismaSuresi = 60,
    transportKuyrukBeklemeSuresi = 300,

    -- Oturum kurulmadan once oyuncu basina tutulabilecek server->client event.
    -- Yuksek yapmak daha cok RAM kullanir; 128 genel kullanim icin yeterlidir.
    transportKuyrukMaksimumEvent = 128,


    -- ======================================================================
    --  2) SUNUCUNUZDA NELER SERBEST?
    -- ======================================================================

    -- Jetpack yasak mı?
    -- Sunucunuzun KENDİ script'lerinin verdiği jetpack (admin paneli,
    -- freeroam menüsü gibi) otomatik serbesttir; bu ayar yalnız hileyle
    -- açılan jetpack içindir. Çoğu sunucuda true bırakabilirsiniz.
    jetpackYasak = true,

    -- Nitro yasak mı?
    -- Sunucunuzun script'lerinin taktığı nitro (tuning/galeri) otomatik
    -- serbesttir; bu ayar yalnız sunucunun vermediği nitro içindir.
    nitroYasak = true,


    -- ======================================================================
    --  3) CEZALAR VE YANLIŞ BAN KORUMASI
    -- ======================================================================

    -- Kurulumdan sonraki ilk kaç saat BAN yerine KICK atılsın?
    -- Yeni kurulumda sunucunuza özel bir script yanlış tespit üretirse
    -- kimse kalıcı ban yemez; siz de kayıtlardan durumu görürsünüz.
    -- Sunucuyu çökerten bozuk paketler bu sürede de banlanır.
    -- 0 yazarsanız bu koruma kapanır.
    ilkKurulumBanKorumasiSaat = 72,

    -- Aynı ban sebebi 10 dakika içinde 2 farklı oyuncuda çıkarsa, 1 saat
    -- boyunca o sebeple ban yerine kick atılsın mı? (Toplu yanlış bana karşı
    -- fren. Yetkililere uyarı düşer.) Açık bırakmanız önerilir.
    banFreni = true,

    -- Ban oyuncunun IP adresine de uygulansın mı?
    -- Türkiye'de birçok internet hattı (özellikle mobil) aynı IP'yi yüzlerce
    -- kişiyle paylaşır; IP banı masum oyuncuları da engeller. Ban her zaman
    -- oyuncunun seri numarasına uygulanır. Önerilen: false
    banIpDahil = false,

    -- Haksız ban mı oldu? Sunucu konsoluna:
    --     acbanlar              → anti-cheat'in attığı son banları listeler
    --     acaf <serial/isim>    → o banı kaldırır
    --     acdoktor              → kurulumunuzu kontrol eder, ne yapmanız
    --                             gerektiğini tek tek yazar

    -- Aşağıdaki iki ayar tekrar sayacı (tekrarSayaci) içindir: aynı hileyi
    -- tekrar tekrar yapan oyuncu süreli yasak alır.

    -- Aynı oyuncu kaçıncı seferde süreli yasak yesin?
    tempBanTekrarSayisi = 3,

    -- Yasak kaç saat sürsün?
    -- 24 = 1 gün    72 = 3 gün    168 = 1 hafta
    tempBanSuresiSaat = 24,


    -- ======================================================================
    --  4) OYUNCU İSMİ NEREDE YAZIYOR?
    --
    --     Bir oyuncu ceza aldığında yetkililere ve kayıtlara ismi yazılır.
    --     Çoğu roleplay sunucusu karakter ismini kendi sisteminde tutar;
    --     öyleyse o ismin nerede saklandığını buraya yazmanız gerekir.
    --
    --     BİLMİYORSANIZ boş bırakın. O zaman oyuncunun MTA nicki kullanılır,
    --     her şey yine çalışır. Doğrusunu öğrenmek için scriptinizi yazan
    --     kişiye şunu sorun:
    --         "Karakter ismini hangi elementData'da tutuyorsun?"
    -- ======================================================================

    -- Karakter isminin saklandığı yerin adı
    -- Örnek:  oyuncuIsmiVerisi = "char:name",
    oyuncuIsmiVerisi = "",

    -- Hesap / kullanıcı adının saklandığı yerin adı
    -- Örnek:  hesapIsmiVerisi = "account:username",
    hesapIsmiVerisi = "",

    -- Kayıtlarda oyuncunun bilgisayar seri numarası da yazsın mı?
    -- Ceza itirazlarında çok işinize yarar, açık bırakın.
    seriGoster = true,

    -- DİKKAT: Yukarıya bir isim yazdıysanız, aynı ismi 6. bölümdeki koruma
    -- listesine de ekleyin. Eklemezseniz hileci kendi ismini değiştirip
    -- kayıtlarda başkası gibi görünebilir.


    -- ======================================================================
    --  5) UYARILAR KİME GİTSİN?
    --
    --     Ciddi bir hile yakalandığında yetkililerin sohbet ekranına uyarı
    --     düşer. Sunucunuz "bu oyuncu yetkilidir" bilgisini nerede tutuyorsa
    --     onu buraya yazın.
    --
    --     BİLMİYORSANIZ boş bırakın. Uyarılar yine sunucu kayıtlarına düşer,
    --     sadece sohbete yazılmaz.
    -- ======================================================================

    -- Örnek:  yetkiliVerisi = { ["admin:duty"] = true },
    -- Örnek:  yetkiliVerisi = { ["yetkiliMi"] = true },
    yetkiliVerisi = {
    },

    -- Yetkililerin admin SEVİYESİNİ tutan elementData adları.
    --
    -- Anti-cheat bunu genelde kendisi bulur: MTA ACL'deki Admin/Moderator
    -- grupları ile "admin_level", "user:admin", "adminLevel" gibi yaygın
    -- adları zaten tanır, ayrıca script'lerinizi okuyup kendi adlarınızı
    -- yakalar. Sunucu açılışında konsolda "yetkiliTespiti=belirsiz" yazarsa
    -- admin seviyenizin tutulduğu adı buraya ekleyin.
    -- Örnek:  yetkiliAnahtarlari = { "yetkiSeviye", "adminRutbe" },
    yetkiliAnahtarlari = {
    },

    -- Oyuncunun hesabına GİRİŞ YAPTIĞINI gösteren elementData adları.
    --
    -- Giriş yapmış ve yetkisi olmayan bir oyuncunun kendi event'iyle kendine
    -- admin seviyesi vermesi (staff paneli açığı) bu bilgiyle ayırt edilir.
    -- "account:id", "account:loggedin", "loggedin", "dbid" gibi yaygın adlar
    -- zaten tanınır; boş bırakırsanız bunlar kullanılır. Sisteminiz farklı
    -- bir ad kullanıyorsa buraya yazın.
    -- Örnek:  girisAnahtarlari = { "hesapNo", "girisYapti" },
    girisAnahtarlari = {
    },

    -- Yetkililer uçma / ışınlanma gibi admin araçlarını kullanırken hareket
    -- ve araç denetimlerinden muaf tutulsun mu?
    yetkiliHareketMuafiyeti = true,


    -- ======================================================================
    --  6) OYUNCU HANGİ BİLGİLERİNİ DEĞİŞTİREMESİN?
    --
    --     MTA'nın bilinen bir açığı var: oyuncunun bilgisayarı, sunucudaki
    --     kendi bilgilerinin çoğunu değiştirebiliyor. Yani hileci kendi
    --     parasını, seviyesini veya yetkisini kendi kendine yükseltebilir.
    --     Burası buna izin verilmeyecek bilgileri belirler.
    --
    --     Sunucunuzda para, seviye, yetki gibi şeyler hangi isimlerle
    --     saklanıyorsa onları yazacaksınız. Bilmiyorsanız scriptinizi yazan
    --     kişiden bu isimlerin listesini isteyin.
    --
    --     İKİ YOL VAR, BİRİNİ SEÇİN:
    --
    --       A YOLU  "Şunları koru" dersiniz. Yazmadıklarınız serbest kalır.
    --               Kurulumu kolaydır, varsayılan yol budur.
    --
    --       B YOLU  "Her şeyi koru, şunlar hariç" dersiniz. Daha güvenlidir;
    --               sunucunuza yarın yeni bir bilgi eklendiğinde o da
    --               kendiliğinden korunur. Kurulumu biraz daha dikkat ister.
    -- ======================================================================

    -- [A YOLU] Şu kelimelerle BAŞLAYAN bütün bilgiler korunur.
    -- Bilgileriniz "char:para", "char:seviye" gibi düzenli isimlerdeyse
    -- hepsini tek tek yazmak yerine sadece başlangıcını yazmanız yeter.
    -- Örnek:  korumaliOnEkler = { "char:", "account:", "admin:", "para:" },
    korumaliOnEkler = {
        -- Örnek (kendi ön eklerinizle değiştirin):
        -- "char:",
        -- "account:",
    },


    -- [A YOLU] Tek tek korunacak bilgiler.
    -- İsimlerin düzenli olması gerekmez, ne yazarsanız o korunur.
    -- Örnek:  korumaliAnahtarlar = { "oyuncubooster", "paraMiktari", "seviye" },
    korumaliAnahtarlar = {
        -- Örnek (kendi anahtarlarınızla değiştirin):
        -- "para",
        -- "yetkiSeviyesi",
        -- "hesapId",
    },


    -- [B YOLU] Bunu true yaparsanız yukarıdaki iki listeye gerek kalmaz.
    -- Aşağıdaki "serbestAnahtarlar" listesi dışında hiçbir bilgiyi oyuncu
    -- değiştiremez.
    --
    -- Açmadan önce aşağıdaki listeyi doldurun: sunucunuzun kendi kodu da
    -- bazı bilgileri oyuncu tarafından yazıyor olabilir. Onları listeye
    -- eklemezseniz o özellikler çalışmaz. (Oyuncu ceza almaz, o bilgi
    -- sadece kaydedilmez.)
    -- "otomatik" (önerilen): anti-cheat açılışta bütün client script'lerini
    -- okur. Hepsi eksiksiz okunabiliyorsa (derlenmiş .luac veya adı
    -- değişkenle üretilen veri yoksa) B yolunu kendiliğinden açar ve
    -- client script'lerinizin yazdığı anahtarları kendisi serbest bırakır.
    -- Okunamayan bir şey varsa sistemi bozmamak için A yolunda kalır.
    -- true = her durumda B yolu, false = her durumda A yolu.
    tumVerileriKoru = "otomatik",

    -- Oyuncunun kendi üzerinde değiştirmesinde sakınca olmayan bilgiler.
    -- Genelde AFK durumu, menü açık mı gibi zararsız şeylerdir.
    -- Client script'lerinizin yazdığı anahtarlar zaten otomatik serbesttir;
    -- buraya yalnız derlenmiş (.luac) script'lerin yazdıklarını ekleyin.
    -- Örnek:  serbestAnahtarlar = { "player:afk", "ui:menuAcik" },
    serbestAnahtarlar = {
    },


    -- ======================================================================
    --  7) OYUNCU PARAMETRESİ KORUMASI
    -- ======================================================================

    -- "otomatik" = öğrenir, güven oluşunca kendisi engeller. (Önerilen)
    -- "rapor"    = öğrenir ve yalnız kayda yazar.
    -- "engelle"  = otomatik yeniden sınıflandırma olmadan zorla engeller.
    -- "kapali"   = bu koruma çalışmaz.
    oyuncuParametresiKorumasi = "otomatik",


    -- ======================================================================
    --  8) KAYITLAR
    -- ======================================================================

    -- Ayrıntılı kayıt tutulsun mu?
    -- Normalde false bırakın. Sadece bir sorunu araştırırken veya bizden
    -- destek alırken true yapın; açıkken çok fazla satır yazar.
    --
    -- KAPALIYKEN (normal kurulum): her tespit tek satır olur —
    --   [anticheat] [WARNING] <açıklama> | code=... action=... player=... serial=...
    -- AÇIKKEN: aynı satırın sonuna kanıt dökümü eklenir (konum geçmişi, hasar
    -- defteri, karar motoru ayrıntısı). Tek satır kilobaytlarca yer tutar ve
    -- konsolu boğar, bu yüzden sürekli açık bırakmayın.
    --
    -- NOT: testModu açıkken bu döküm zaten otomatik açılır; kalibrasyon
    -- sırasında ayrıca true yapmanız gerekmez.
    -- Kick ve ban islemlerinin gonderilecegi musteri Discord webhook'u.
    -- Bos birakilirsa musteri Discord logu kapali olur. Gelistirici webhook'u
    -- urunun derlenmis server tarafinda saklanir ve buradan degistirilemez.
    discordWebhook = "",

    logAyrintili = false,


    -- ======================================================================
    --  9) TEST MODU
    --
    --     DİKKAT: Bu ayarı açık bırakırsanız sunucunuz korumasız kalır.
    -- ======================================================================

    -- Test modu açıksa hile tespiti normal çalışmaya devam eder, fakat
    -- KİMSE ATILMAZ VE YASAKLANMAZ. Tespit edilen her şey sadece yetkili
    -- sohbetine ve kayıtlara "test_kick", "test_ban" olarak yazılır.
    --
    -- Test modu ayrıca ayrıntılı kanıt dökümünü açar (bkz. logAyrintili):
    -- kalibrasyon sırasında haksız tespiti incelemek için gereken veri budur.
    -- false yaptığınızda kayıtlar tekrar tek satırlık özete döner.
    --
    -- Ne zaman kullanılır?
    --   • Kurulumdan sonra, korumanın kendi oyuncularınızı yanlışlıkla
    --     yakalayıp yakalamadığını görmek için birkaç gün açık bırakın.
    --   • Kayıtlarda haksız bir tespit görürseniz bize bildirin.
    --   • Her şey temizse false yapın.
    --
    -- Açık kaldığı sürece sunucu konsoluna her başlangıçta uyarı yazılır.
    testModu = false,


    -- ======================================================================
    --  9) OTOMATİK GÜNCELLEME
    --
    --     Hile yazarları sürekli yeni yöntem deniyor. Bu yüzden otomatik
    --     güncelleme ZORUNLUDUR ve kapatılamaz; açma/kapama ayarı yoktur.
    --
    --     NASIL ÇALIŞIR?
    --       • Koruma, yeni bir sürüm var mı diye arada bir kontrol eder.
    --       • Varsa dosyaları arka planda indirir ve SHA256 ile doğrular.
    --       • Tek bir dosya bile tutmazsa hiçbir şey uygulanmaz.
    --       • Doğrulanan sürüm, resource temizce durdurulurken yerine konur
    --         ve sonraki başlangıçta devreye girer.
    --       • Sunucunuz kapanmaz, oyuncular düşmez, kimse atılmaz.
    --       • Bu dosyaya (config.lua) asla dokunmaz, ayarlarınız korunur.
    -- ======================================================================

    -- Hangi sürüm kanalı kullanılsın?
    --   "stable" = test edilmiş, önerilen. (Bunu kullanın.)
    --   "beta"   = yeni tespitlerin erken denendiği kanal. Bize yardım
    --              etmek istiyorsanız açın; yanlış tespit ihtimali vardır.
    guncellemeKanali = "stable",

    -- ================= MARKALAMA (ek hizmet) =================
    -- Aşağıdaki ayarlar yalnızca ÖZELLEŞTİRME ANAHTARI olan sunucularda
    -- çalışır. Anahtar yoksa doldurmanızın hiçbir etkisi olmaz.
    --
    -- Anahtar girildiğinde Amcaoglu adı ve Discord adresleri oyuncuların
    -- gördüğü HER YERDEN kalkar: giriş mesajı, kick/ban ekranı, ceza
    -- duyurusu, yetkili uyarısı ve kendi Discord kayıt kanalınız.
    --
    -- Anahtar aktifken oyuncu girişindeki koruma mesajı otomatik olarak
    -- hiç gönderilmez, ayrıca ayarlamanız gerekmez.
    --
    -- Ceza metinlerinin kendisi değiştirilemez; yalnız isim, link ve renk
    -- ayarlanır.
    --
    -- Anahtar için: https://discord.gg/amcaoglu

    -- Kick/ban ekranında, ceza duyurusunda ve yetkili uyarılarında
    -- görünecek isim. Boş bırakırsanız "Amcaoglu-AC" kullanılır.
    markaAdi = "",

    -- Markalama anahtarı. Yukarıdaki isme özeldir, destek ekibi verir.
    -- Boş bırakırsanız veya isimle eşleşmezse varsayılan markalama kullanılır.
    markaAnahtari = "",

    -- Kick/ban ekranında görünecek kısa iletişim adresi (kendi Discord
    -- adresiniz gibi). Boş bırakırsanız hiç link gösterilmez.
    markaLinki = "",

    -- Ceza duyurusu tüm oyunculara chat'e düşsün mü?
    cezaDuyurusuGoster = true,

    -- Ceza duyurusunun chat rengi (kırmızı, yeşil, mavi / 0-255).
    -- Satırı silerseniz varsayılan renk kullanılır.
    markaRengi = { 255, 194, 0 },
}
