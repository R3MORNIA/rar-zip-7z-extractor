# RAR/ZIP/7Z Batch Extractor

A simple Windows batch script that extracts the full contents of every `.rar`, `.zip`, and `.7z` archive in a folder — all at once.

Each archive gets its own named subfolder in the output, so files with similar or identical names never overwrite each other.

## Why this script?

Windows' / WinRAR's built-in "Extract All" for multiple selected archives:
- Can behave inconsistently (sometimes only extracts one of several selected archives)
- Can silently hang or fail on certain zip files without a clear error

This script processes every archive one by one, reliably, and reports how many succeeded or failed.

## How it works

```
your_folder/
├── archive1.rar
├── archive2.zip
├── archive3.7z
└── extract-all-7zip.bat

after running:

your_folder/
├── extracted/
│   ├── archive1/
│   │   └── (full contents of archive1)
│   ├── archive2/
│   │   └── (full contents of archive2)
│   └── archive3/
│       └── (full contents of archive3)
├── archive1.rar
├── archive2.zip
├── archive3.7z
└── extract-all-7zip.bat
```

## Requirements

This script uses **7-Zip** (not WinRAR). Free and open source.

1. Download and install 7-Zip from [7-zip.org](https://www.7-zip.org) (default install options are fine)
2. It usually installs to `C:\Program Files\7-Zip\7z.exe` — the script assumes this path by default
3. If yours is installed elsewhere, edit this line in the script:
   ```
   set "SEVENZIP=C:\Program Files\7-Zip\7z.exe"
   ```

## Usage

1. Copy `extract-all-7zip.bat` into the folder containing your archives
2. Double-click to run it
3. You'll see a line per archive as it's processed, then a summary of how many succeeded/failed
4. Results land in the `extracted` folder
5. At the end, it offers to delete the original archive files — type **E** to confirm deletion, or **H** to keep them

## Notes

- The script preserves each archive's internal folder structure
- If an archive fails, it prints an error and you can check `output.log` for details
- Deletion is permanent — don't confirm it until you've checked the extracted results

## License

MIT — use, modify, and share freely.

---

# RAR/ZIP/7Z Toplu Ayıklayıcı (Türkçe)

Bir klasördeki tüm `.rar`, `.zip`, `.7z` arşivlerinin **tüm içeriğini** tek seferde ayıklayan basit bir Windows batch script'i.

Her arşiv için kendi adında ayrı bir alt klasör oluşturulur, böylece hangi dosyanın hangi arşivden geldiği karışmaz ve aynı isimli dosyalar birbirinin üzerine yazılmaz.

## Neden bu script?

Windows'un / WinRAR'ın "Tümünü Ayıkla" özelliği:
- Çoklu arşiv seçiminde tutarsız davranabiliyor (bazen sadece bir kısmını ayıklıyor)
- Zip dosyalarında bazen sessizce takılıp hata vermeden duruyor

Bu script tüm arşivleri sırayla, tek tek, güvenilir şekilde işler ve hangisinin başarılı hangisinin başarısız olduğunu sana raporlar.

## Nasıl çalışır

```
seçtiğin_klasör/
├── arsiv1.rar
├── arsiv2.zip
├── arsiv3.7z
└── extract-all-7zip.bat

çalıştırdıktan sonra:

seçtiğin_klasör/
├── extracted/
│   ├── arsiv1/
│   │   └── (arşivin tüm içeriği)
│   ├── arsiv2/
│   │   └── (arşivin tüm içeriği)
│   └── arsiv3/
│       └── (arşivin tüm içeriği)
├── arsiv1.rar
├── arsiv2.zip
├── arsiv3.7z
└── extract-all-7zip.bat
```

## Gereksinimler

Bu script **7-Zip** kullanır (WinRAR değil). Ücretsiz ve açık kaynaktır.

1. [7-zip.org](https://www.7-zip.org) adresinden Windows sürümünü indir, kur (varsayılan ayarlarla devam edilebilir)
2. Kurulum yolu genelde otomatik olarak `C:\Program Files\7-Zip\7z.exe` olur — script bu yolu varsayılan olarak kullanır
3. Eğer farklı bir yere kurduysan, script içindeki şu satırı kendi yoluna göre düzenle:
   ```
   set "SEVENZIP=C:\Program Files\7-Zip\7z.exe"
   ```

## Kullanım

1. `extract-all-7zip.bat` dosyasını, arşivlerin bulunduğu klasöre kopyala
2. Çift tıkla, çalıştır
3. Her arşiv için "Isleniyor: ..." satırı görürsün, işlem bitince kaç tanesinin başarılı/başarısız olduğunu gösterir
4. Sonuçlar `extracted` klasöründe olur
5. İstersen script sonunda arşiv dosyalarını (rar/zip/7z) silmeyi de teklif eder — **E** ile onaylarsan siler, **H** ile arşivler olduğu gibi kalır

## Notlar

- Script arşivin klasör yapısını **korur** (arşiv içinde alt klasör varsa o da aynen ayıklanır)
- Bir arşiv işlenirken hata olursa "HATA olustu" yazar, `output.log` dosyasına bakarak sebebini görebilirsin
- Silme işlemi geri alınamaz — arşivlerin ayıklandığından emin olmadan **E** yazma

## Lisans

MIT — özgürce kullan, değiştir, dağıt.
