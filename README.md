# Atölye Mürekkep — Tek Sayfa Tanıtım Sitesi

Özel üretim koleksiyon **dolma kalem** ve **mekanik kalemlerin** tanıtıldığı,
bağımlılığı olmayan statik bir web sitesi. Saf HTML + CSS — build adımı yok.

## Dosyalar
- `index.html` — sayfanın tüm içeriği ve yapısı
- `style.css` — tüm stiller (renk paleti `:root` içinde CSS değişkenleriyle)

## Nasıl açılır
`index.html` dosyasına çift tıklayın; tarayıcıda açılır. Sunucu gerekmez.
Alternatif (PowerShell):

```powershell
Start-Process .\index.html
```

## İçeriği nasıl güncellerim?

### Metinler
`index.html` içindeki başlıklar, tanıtım paragrafları ve model adlarını
(`Meridyen`, `Çizgi` vb.) doğrudan düzenleyin. Marka adı `Atölye Mürekkep`
olarak geçer — değiştirmek için arayıp toplu güncelleyebilirsiniz.

### Gerçek fotoğrafları ekleme
Görsellerin olduğu yerlerde şu an yer tutucu kutular var
(`<div class="card-media placeholder">` ve `<div class="zanaat-media placeholder">`).
Bir fotoğraf eklemek için ilgili bloğu şununla değiştirin:

```html
<div class="card-media">
  <img src="gorseller/dolma-kalem.jpg" alt="Dolma kalem" style="width:100%;height:100%;object-fit:cover;">
</div>
```

`gorseller/` adında bir klasör açıp fotoğraflarınızı oraya koymanız yeterli.

### Renkler
`style.css` dosyasının başındaki `:root` bloğundan paleti değiştirebilirsiniz
(`--cream`, `--navy`, `--gold` ...).

### İletişim bilgileri
`index.html` içindeki `#iletisim` bölümünde e-posta (`atolye@example.com`),
telefon ve sosyal medya bağlantılarını kendi bilgilerinizle güncelleyin.
