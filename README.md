# 🌀 ld-collectibles (Znajdźki RSG)

Prosty, wydajny i nowoczesny system znajdziek dla serwerów **RedM** oparty na frameworku **RSG-Core**. Skrypt wykorzystuje potężne narzędzia od zespołu **Overextended (OX)**, co gwarantuje zerowe obciążenie procesora (0.00ms resmon) oraz intuicyjny interfejs.

## ✨ Funkcje

* **Optymalizacja OX:** Wykorzystuje `ox_target` zamiast zasobożernych pętli dystansu.
* **System Ekwipunku:** Pełna integracja z `ox_inventory` (dodawanie przedmiotów, sprawdzanie wagi).
* **Interaktywne UI:** Wykorzystuje `ox_lib` do progresbarów i nowoczesnych powiadomień.
* **Łatwa Konfiguracja:** Dodawanie nowych przedmiotów sprowadza się do dopisania kilku linijek w `config.lua`.
* **Animacje:** Wbudowana animacja przeszukiwania i schylania się po przedmiot.

## 🛠️ Wymagania (Dependencies)

Zanim uruchomisz skrypt, upewnij się, że posiadasz zainstalowane:

* [rsg-core](https://www.google.com/search?q=https://github.com/RSG-Core/rsg-core)
* [ox_lib](https://github.com/overextended/ox_lib)
* [ox_target](https://github.com/overextended/ox_target)
* [ox_inventory](https://github.com/overextended/ox_inventory)

## 📥 Instalacja

1. Pobierz repozytorium lub skopiuj pliki do folderu `resources/[scripts]/ld-collectibles`.
2. Dodaj przedmioty zdefiniowane w `config.lua` do swojego folderu `rsg-core/shared/items.lua` (lub `ox_inventory/data/items.lua`).
3. Dodaj następującą linię do swojego pliku `server.cfg`:
```cfg
ensure ld-collectibles

```



## ⚙️ Konfiguracja

Wszystkie znajdźki ustawisz w pliku `config.lua`. Przykład:

```lua
["old_relic"] = {
    label = "Starożytna Relikwia",
    coords = vector3(x, y, z),
    model = `p_antique_watch01x`,
    item = "gold_nugget",
    count = 1
}

```

## 📜 Licencja

Projekt stworzony dla społeczności RedM. Możesz go dowolnie modyfikować pod własne potrzeby.
