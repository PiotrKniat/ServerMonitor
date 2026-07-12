# ServerMonitor - iOS App

## 1. Krótki opis projektu
Aplikacja mobilna dla systemu iOS zbudowana w technologii Swift. Służy jako uproszczony dashboard do monitorowania stanu wirtualnych i fizycznych serwerów. Aplikacja działa lokalnie, odczytując parametry maszyn z wbudowanego pliku konfiguracyjnego JSON i prezentując je w czytelnym, nowoczesnym interfejsie.

## 2. Architektura i rozszerzony opis działania
Aplikacja została zaprojektowana w oparciu o wzorzec architektoniczny **MVVM (Model-View-ViewModel)**, co zapewnia pełną separację logiki biznesowej od warstwy widoku.
* **Model (`Server.swift`):** Definiuje strukturę danych maszyny. Wykorzystuje protokół `Codable` do automatycznego mapowania danych z formatu JSON oraz `Identifiable` z przypisaniem adresu IP jako unikalnego klucza (`id`), co zapobiega błędom nawigacji w SwiftUI podczas przeładowywania listy.
* **ViewModel (`ServerViewModel.swift`):** Zarządza stanem aplikacji. Implementuje funkcję `loadLocalData()`, która asynchronicznie parsuje plik `servers.json` do pamięci urządzenia. Zawiera również metody do modyfikacji tablicy serwerów (dodawanie/usuwanie).
* **View (`ContentView.swift`):** Reaktywny interfejs oparty na SwiftUI. Dynamicznie reaguje na zmiany w ViewModelu. Wykorzystuje zaawansowane modyfikatory widoku, takie jak `.searchable` (do filtrowania listy w czasie rzeczywistym) oraz `.refreshable` (do obsługi natywnego gestu pull-to-refresh).

Aplikacja posiada zaimplementowaną logikę ostrzegawczą, widok listy automatycznie analizuje parametry z modelu i zmienia kolor wskaźnika statusu (zielony/czerwony), jeśli symulowane użycie dysku lub pamięci RAM przekroczy krytyczny próg 90%.

## 3. Wymagania funkcjonalne
1. **Wyświetlanie listy:** Aplikacja parsuje i wyświetla listę serwerów z pliku `servers.json` na ekranie głównym.
2. **Dodawanie serwera:** Użytkownik może ręcznie dodać nową maszynę poprzez formularz dostępny pod przyciskiem "Dodaj" na pasku nawigacyjnym.
3. **Usuwanie serwera:** Zaimplementowano natywny gest przesunięcia w lewo (swipe-to-delete) pozwalający na usunięcie węzła z listy.
4. **Prezentacja szczegółów:** Kliknięcie w element listy otwiera nowy widok prezentujący szczegółowe obciążenie (Zajętość dysku, RAM) w formie pasków postępu.
5. **Odświeżanie danych:** Użytkownik może wymusić przeładowanie danych z pliku korzystając z przycisku w widoku szczegółów lub za pomocą gestu pull-to-refresh na ekranie głównym.

## 4. Wymagania pozafunkcjonalne
1. Aplikacja została w całości napisana w języku Swift z wykorzystaniem deklaratywnego frameworka SwiftUI.
2. Interfejs jest w pełni responsywny i natychmiastowo reaguje na wpisywane frazy w pasku wyszukiwania, nie blokując wątku głównego aplikacji podczas parsowania danych.

## 5. Potencjalni odbiorcy systemu
* Administratorzy systemów IT poszukujący lekkiego, mobilnego widoku na swoją infrastrukturę.
* Entuzjaści rozwiązań self-hosted i homelab, którzy monitorują domowe klastry serwerowe.

## 6. Korzyści dla Użytkowników
* Możliwość błyskawicznej, wizualnej oceny obciążenia maszyny (kolorowe wskaźniki) bez konieczności zestawiania połączenia terminalowego (SSH).
* Szybkie wyszukiwanie konkretnej maszyny w gąszczu infrastruktury dzięki zintegrowanej wyszukiwarce filtrującej po nazwie lub adresie IP.

## 7. Instrukcja uruchomienia
1. Otwórz plik `ServerMonitor.xcodeproj` w środowisku Xcode.
2. Upewnij się, że wybrano symulator systemu iOS (np. iPhone 17 Pro).
3. Naciśnij `Cmd + R` (lub przycisk Play), aby skompilować i uruchomić projekt. Plik `servers.json` z testowymi danymi jest już dołączony do zasobów projektu.
