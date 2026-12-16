# Servis takip

Şarj istasyonu ve batarya sistemleri için satış sonrası servis takip uygulaması:
arıza / bakım kayıtları, uzaktan ve saha müdahaleleri, değişen parçalar, cihaz geçmişi ve raporlar.

Tek sayfalık bir web uygulamasıdır. Kayıtlar Supabase veritabanında tutulur,
sayfa GitHub Pages üzerinden yayınlanır. Kurulum gerektirmez; kullanıcılar adresi tarayıcıdan açar.

## Dosyalar

| Dosya | Ne işe yarar |
|---|---|
| `index.html` | Uygulamanın kendisi |
| `config.js` | Supabase adresi ve anahtarı |
| `supabase/schema.sql` | Veritabanı tabloları ve güvenlik kuralları |

## Kurulum (bir kez)

### 1. Supabase
1. https://supabase.com adresinde ücretsiz hesap açın, **New project** ile proje oluşturun (bölge: Frankfurt / eu-central önerilir).
2. **SQL Editor > New query**: `supabase/schema.sql` dosyasının içeriğini yapıştırıp **Run**.
3. **Authentication > Sign In / Providers**: "Allow new users to sign up" seçeneğini **kapatın** (kimse kendi kendine hesap açamasın).
4. **Authentication > Users > Add user**: her çalışan için e-posta ve şifre ile kullanıcı ekleyin ("Auto confirm user" işaretli olsun).
5. **Project Settings > API**: `Project URL` ve `anon public` anahtarını `config.js` dosyasına yazın.

### 2. GitHub Pages
1. Depoda **Settings > Pages**: Source = *Deploy from a branch*, Branch = `main`, klasör = `/ (root)` > Save.
2. Birkaç dakika sonra adres `https://<kullanici-adi>.github.io/<depo-adi>/` olarak yayına girer.

## Güncelleme

`main` dalına yapılan her değişiklik GitHub Pages tarafından otomatik yayınlanır.
Kullanıcılar sayfayı yenilediğinde yeni sürümü görür. Kayıtlar veritabanında olduğu için güncellemelerden etkilenmez.

## Yedek

Uygulamadaki **CSV indir** düğmesi tüm kayıtları Excel'de açılabilir dosya olarak indirir.
Supabase ücretsiz pakette otomatik yedek yoktur; düzenli CSV almanız önerilir.
