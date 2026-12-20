# Movie Recommendation Expert System

System ekspercki do rekomendacji filmów zrealizowany w oparciu o silnik wnioskowania CLIPS (`clipspy`) oraz interfejs graficzny w Pythonie (`tkinter`).

## Autorzy
* Dominik Fischer 164176
* Oskar Cywiński 164126

## Środowisko i biblioteki
* **Python:** 3.14.8
* **clipspy:** 1.0.6
* **GUI:** tkinter (biblioteka standardowa Pythona)
* **Kompilacja (.exe):** PyInstaller 6.22.3

## Architektura projektu
* `knowledge_base.clp` – baza wiedzy (szablony faktów, reguły dialogu i wnioskowania).
* `resources.json` – zewnętrzny plik zasobowy zawierający treści pytań, etykiety opcji, komunikaty GUI oraz tytuły filmów.
* `main.py` – warstwa interfejsu użytkownika i komunikacji z silnikiem CLIPS (brak danych przedmiotowych w kodzie).
* `dist/` – skompilowana wersja wykonywalna (`main.exe`) wraz z zewnętrznymi plikami `knowledge_base.clp` i `resources.json` (otwarta architektura – edycja reguł i tekstów nie wymaga ponownej kompilacji).

## Założenia projektowe bazy wiedzy
* **Rola faktu `current-question`:** Fakt `(current-question ...)` pełni wyłącznie rolę protokołu komunikacji CLIPS → GUI (przekazuje do interfejsu identyfikator atrybutu, typ pytania oraz dostępne opcje) i zapewnia wyświetlanie jednego pytania naraz. Nie jest faktem sterującym fazami wnioskowania — o tym, jakie pytanie zostanie zadane i jaka rekomendacja zostanie wyprowadzona, decydują wyłącznie fakty przedmiotowe `(preference ...)` zgromadzone w pamięci roboczej (bez użycia `salience`).
* **Współdzielony kontekst (`subtitles`):** Reguły `ask-subtitles` i `ask-subtitles-2` pytają o ten sam atrybut w różnych gałęziach (`documentary` oraz `thriller`). Jeżeli użytkownik wybierze oba gatunki, pytanie o napisy pada tylko raz, a uzyskany fakt przedmiotowy jest wykorzystywany w obu gałęziach wnioskowania.

## Odstępstwa od grafu
Wszystkie 47 rekomendacji i ścieżki prowadzące do nich są zgodne z grafem. Zmieniono jedynie formę niektórych pytań, aby odpowiadała naturze odpowiedzi:
* **Wybór gatunku (`genre`):** łańcuch pytań tak/nie *„Want your night to be action packed?” → „What about a documentary?” → „Monsters, murderers and madness?” → „Are you in the mood to laugh?” → „Do you hunger for adventure?” → „Care for some criminal intent?” → „Ready for some romance?”* zastąpiono jednym pytaniem wielokrotnego wyboru (`action`, `documentary`, `horror`, `comedy`, `adventure`, `crime`, `romance`, `thriller`). Gatunki się nie wykluczają, więc użytkownik może wybrać kilka i otrzymać rekomendację dla każdego z nich. Odpowiedź „No” na wszystkie pytania łańcucha (ostatnia gałąź grafu) odpowiada opcji `thriller`.
* **Temat dokumentu (`doc_topic`):** łańcuch *„Do you consider snowboard films to be documentaries?” → „...maximum rock?” → „Take it to the streets?” → „...religion...?” → „Are you a Woody Allen fan?”* zastąpiono pytaniem wielokrotnego wyboru (`snowboard`, `rock`, `street`, `religion`, `woody_allen`, `other`). Opcja `other` odpowiada odpowiedzi „No” na wszystkie pytania łańcucha i prowadzi do pytania o napisy.
* **Rodzaj horroru (`horror_style`):** łańcuch *„Should there be a blood-soaked chainsaw...?” → „Three parts classic horror, one part something new?” → „Do abandoned asylums scare the sense out of you?”* zastąpiono pytaniem jednokrotnego wyboru (`chainsaw`, `classic_new`, `asylums`, `other`). Opcja `other` odpowiada odpowiedzi „No” na wszystkie pytania łańcucha (*Insidious*).
* **Napisy (`subtitles`):** pytania *„Do subtitles bother you?”* (gałąź dokumentów) i *„Are subtitles going to be a problem?”* (gałąź thrillerów) dotyczą tej samej cechy użytkownika, dlatego reprezentuje je jeden atrybut (szczegóły wyżej).

## Uruchomienie ze źródeł
```bash
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python main.py