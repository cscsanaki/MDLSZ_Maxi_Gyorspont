# MDLSZ Maxi Gyorspont

**MDLSZ Maxi Gyorspont** alkalmazás a Maxi gyorspont-lövészeti versenyek helyszíni adminisztrációjához. A programmal versenyzőket kereshetsz, nevezhetsz, egész pontszámot rögzíthetsz, megtekintheted az állást, és kezelheted az élmezőny holtversenyeit.

> **Első kiadás: v1.0.0**

A kezdőképernyő MDLSZ és Gyorspont logót jelenít meg. A frissítéskereső a futtatott rendszerhez illő Windows- vagy macOS-kiadást nyitja meg.

## Letöltés

A kiadások közzététele után itt érhetők el a fájlok:

- [Windows EXE letöltése](https://github.com/cscsanaki/MDLSZ_Maxi_Gyorspont/releases/latest/download/MDLSZ_Maxi_Gyorspont.exe)
- [macOS Apple Silicon alkalmazás letöltése](https://github.com/cscsanaki/MDLSZ_Maxi_Gyorspont/releases/latest/download/MDLSZ_Maxi_Gyorspont-macOS-AppleSilicon.zip)
- [macOS Intel alkalmazás letöltése](https://github.com/cscsanaki/MDLSZ_Maxi_Gyorspont/releases/latest/download/MDLSZ_Maxi_Gyorspont-macOS-Intel.zip)
- [Összes kiadás megtekintése](https://github.com/cscsanaki/MDLSZ_Maxi_Gyorspont/releases)

A Windowsos EXE önálló, egyfájlos alkalmazás. A macOS-letöltés egy `.app` alkalmazást tartalmazó ZIP. A macOS-csomag nincs Apple Developer ID-val aláírva és notarizálva, ezért a Gatekeeper első indításkor figyelmeztethet.

## Főbb funkciók

- Versenyzők keresése versenyengedély-szám alapján a munkafüzet rejtett `Versenyengedelyek` lapjáról.
- Nevezés és nevezés visszavonása a nyolc Maxi versenyszám bármelyikében.
- 0 és 200 közötti egész pontszám, illetve fegyverhiba rögzítése.
- Az indulók, a nevezések és az eredmények áttekintése.
- A versenyszámonkénti élmezőny megjelenítése.
- Pontazonosság esetén belső 10, külső 10, 9 és 8 találat számosságának megadása és figyelembevétele.
- Mentés a kiválasztott Excel-munkafüzetbe; a program megőrzi a cellastílusokat és képleteket.
- Biztonsági `.bak` másolat készítése a munkafüzet első megnyitásakor.

## Támogatott versenymunkafüzet

A program a mellékelt `2026_677.xlsx` mintamunkafüzet munkalapneveit ellenőrizve ezekkel a Maxi versenyszámokkal működik:

- `KKPI - Nyílt(maxi)`
- `KKPI - Optika(maxi)`
- `NKPI - Nyílt(maxi)`
- `NKPI - Optika(maxi)`
- `KKPU - Nyílt(maxi)`
- `KKPU - Optika(maxi)`
- `NKPU - Nyílt(maxi)`
- `NKPU - Optika(maxi)`

A rejtett `Versenyengedelyek` munkalap szükséges. A sörétes versenyszámok nincsenek támogatva. Az indulói adatok a 6. sortól kezdődnek; az alkalmazás szükség esetén bővíti a táblázatot.

A `Versenyengedelyek` lapon az A oszlop a versenyengedély-számot, a B oszlop a nevet, a C oszlop az egyesületet tartalmazza.

## Futtatás Pythonból

Python 3.11 vagy újabb verzióval:

```bash
python -m pip install -r requirements.txt
python mdlsz_maxi_gyorspont.py
```

## Önálló alkalmazás készítése

### Windows

Windows alatt kattints duplán a `build_exe.bat` fájlra. A kész EXE a `dist/MDLSZ_Maxi_Gyorspont.exe` helyre kerül.

### macOS

macOS-en futtasd a `bash build_macos.sh` parancsot. A `.app` csomag a `dist/MDLSZ_Maxi_Gyorspont.app` mappában készül el.

## Automatikus kiadási build

A GitHub Actions a `v*` kiadást közzététele után Windows EXE-t, valamint Apple Silicon és Intel macOS-alkalmazást épít. A kész fájlokat automatikusan a GitHub Release-hez csatolja. Az **Actions → Build Windows and macOS apps → Run workflow** kézi indítással is használható.

## Adatkezelés

A kiválasztott munkafüzetet a program közvetlenül módosítja. Első használat előtt készíts külön másolatot, és először azon próbáld ki. A munkafüzet versenyzők személyes adatait tartalmazhatja. Valódi versenyadatot, munkafüzetet vagy `.bak` fájlt ne tölts fel ebbe a nyilvános repóba.

## Közreműködés és hibajelzés

Hibát vagy fejlesztési ötletet az **Issues** oldalon jelezhetsz. Módosítási javaslatot pull requestként is beküldhetsz. Közreműködés előtt olvasd el a [CONTRIBUTING.md](CONTRIBUTING.md) fájlt. Kérjük, személyes vagy valódi versenyadatot ne csatolj.

## Licenc

A projekt az [MIT licenc](LICENSE) feltételei szerint használható.
