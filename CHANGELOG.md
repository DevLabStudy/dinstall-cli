# Historia zmian (Changelog)

Wszystkie istotne zmiany w projekcie **dinstall** są dokumentowane w tym pliku.

## Unreleased

- Naprawiono rozpoznawanie instalacji ze źródeł, porównywanie wersji semver
  oraz obsługę błędów sieci, limitów API i brakujących plików wydania.
- Aktualizacje Debian używają APT i prywatnego katalogu tymczasowego, a AppImage
  jest weryfikowany przed atomową podmianą.

## [v2.1.3] — 2026-12-27

> Wydanie głównie dokumentacyjne: aktualizacja strony projektu i faviconów. Kod aplikacji nie zmienił się funkcjonalnie względem v2.1.2 (podniesiono tylko numer wersji w paczkach).

### Strona dokumentacji (`docs/index.html`)
- Terminal wysunięty na pierwszy plan: pełna szerokość, pasek statusu, kolorowanie składni (komendy, podkomendy, flagi, argumenty) i kopiowanie komend jednym kliknięciem (`dinstall detect`, `dinstall search dns`, `dinstall install curl git`).
- Cztery bloki trybów pracy — GTK GUI, TUI curses, CLI headless i AppImage — z komendą uruchomienia, przyciskiem pobierania i poleceniami weryfikacji SHA256 (`SHA256SUMS.txt`).
- Pełny, odporny na cache zestaw faviconów: SVG, PNG 32×32, ICO 16/32 oraz Apple Touch Icon 180×180.

## [v2.1.2] — 2026-12-21

### RPM i wydanie
- Dopracowano spec, zależności GTK/Pythona/PolicyKit i skrypt `rpmbuild`; RPM jest budowany i testowany w workflow wydania.
- Aktualizowanie i usuwanie instalacji RPM kieruje do DNF zamiast używać ścieżki `.deb` lub usuwać pliki poza bazą RPM.
- Dodano brakujący `updater.py` do pakietów `.deb`, AppImage i instalacji ze źródeł oraz ujednolicono numer wersji GUI.

## [v2.1.1] — 2026-12-13

### Poprawki
- Usunięto białe tło wokół listy pakietów i panelu bocznego w GTK 3 poprzez jawne ustawienie ciemnego tła dla `scrolledwindow`, `viewport`, `list`, `stack` i `box`.
- Naprawiono kontrast tytułu (`#f8fafc`) i opisu (`#94a3b8`) na zainstalowanych pakietach oraz ujednolicono ciemny styl przycisków (`#131c2e` / `#1e293b`).

## [v2.1.0] — 2026-12-13

### Nowości
- Dodano system automatycznych aktualizacji (`updater.py`) odpytujący GitHub Releases API z cache w `~/.cache/dinstall/update_check.json` (TTL 6h) oraz weryfikacją sumy kontrolnej `SHA256`.
- Obsługa aktualizacji zarówno dla instalacji systemowej `.deb` (`pkexec` / `sudo`), jak i `AppImage` (podmiana pliku z kopią zapasową `.bak` i restartem).
- Dodano flagi CLI `--check-update` oraz `--update` (z paskiem postępu w terminalu) w `dinstall.py`.
- Dodano sprawdzanie aktualizacji w tle w GUI (`gui.py`) wraz z miętowym banerem powiadomień, oknem **„Co nowego?”** i przyciskiem **„Aktualizuj teraz”**.

## [v2.0.6] — 2026-12-13

### Interfejs / UX
- Wprowadzono nowoczesny ciemny motyw GTK 3 (`Gtk.CssProvider`) spójny ze stroną `dinstall.devlabstudy.ovh` (`#090d16` tło okna, `#131c2e` karty z obramowaniem `1px solid rgba(148, 163, 184, 0.16)` i podświetleniem `#4ade80`).
- Dodano czytelne badge kategorii i statusu (`APT`, `BUNDLE`, `ZAINSTALOWANO`) oraz wyraźne przyciski instalacji (`#10b981` / `#4ade80`) i usuwania (`#ef4444`).
- Dodano ikonę czyszczenia pola wyszukiwania (`edit-clear-symbolic`).

### Poprawki
- Naprawiono wyszukiwarkę w GUI (`gui.py`): podłączono sygnały `search-changed`, `changed` oraz `activate` (Enter).
- Wyszukiwarka filtruje teraz lokalny katalog (`catalog.json` i `bundles.json` — po nazwie, opisie, kategorii i nazwie pakietu, case-insensitive) oraz asynchronicznie wyniki z `apt-cache search` w wątku `threading.Thread` z debounce `250 ms`, aktualizacją przez `GLib.idle_add` i komunikatami `Szukanie...` / `Brak wyników`.
- Zoptymalizowano `PackageManager.search` w `package_manager.py` poprzez limitowanie wyników przed sprawdzaniem statusu instalacji.

## [v2.0.5] — 2026-12-13

### Poprawki
- Naprawiono inicjalizację i odstępy wierszy `Gtk.ListBox` w GTK 3.
- Dodano headless test startu okna GUI (`tests/test_gui_window.py`) uruchamiany pod `xvfb-run`.

## [v2.0.4] — 2026-12-13

### Poprawki
- Naprawiono ścieżki danych w trybie przenośnym `--portable` dla AppImage poprzez przekierowanie katalogów XDG (`XDG_DATA_HOME`, `XDG_CONFIG_HOME`, `XDG_CACHE_HOME`) do lokalnego katalogu aplikacji.
- Naprawiono uruchamianie GUI w środowisku AppImage.

## [v2.0.1] — 2026-12-13

### Poprawki
- Naprawiono kompatybilność biblioteki `libexpat` w paczce AppImage na systemie Debian 12.
- Usprawniono mechanizm uwierzytelniania `pkexec` oraz instalację z obrazu FUSE AppImage (`system_integration.py`).
- Poprawiono skrypt instalacyjny `install.sh`.

## [v2.0.0] — 2026-12-13

### Nowości
- Pierwsze wydanie nowej generacji `dinstall`: interfejs desktopowy GTK 3 (`gui.py`), paczka AppImage oraz strona projektu (`docs/index.html`).
- Dodano obsługę bundli (`bundles.json`) oraz rozszerzonego katalogu aplikacji (`catalog.json`).

## [v0.3]

### Nowości
- Wczesna wersja konsolowa (CLI / TUI oparte o `curses`) z obsługą wykrywania dystrybucji (`detect.py`) oraz podstawowym menedżerem pakietów (`package_manager.py`).
