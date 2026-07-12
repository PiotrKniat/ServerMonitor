import SwiftUI
import Combine

// Klasa zarządzająca danymi i logiką aplikacji
class ServerViewModel: ObservableObject {
    @Published var servers: [Server] = []
    
    // Inicjalizator, ładuje dane od razu przy starcie aplikacji
    init() {
        loadLocalData()
    }
    
    // Funkcja do pobierania danych z lokalnego pliku JSON
    func loadLocalData() {
        guard let url = Bundle.main.url(forResource: "servers", withExtension: "json") else {
            print("Błąd: Nie znaleziono pliku servers.json")
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            let loadedServers = try JSONDecoder().decode([Server].self, from: data)
            
            DispatchQueue.main.async {
                self.servers = loadedServers
            }
        } catch {
            print("Błąd podczas parsowania JSONa: \(error)")
        }
    }
    
    // Funkcja dodająca nowy serwer do listy
    func addServer(name: String, ip: String) {
        // Losujemy początkowe wartości zużycia zasobów do testów
        let newServer = Server(name: name, ipAddress: ip, diskUsage: Int.random(in: 10...40), ramUsage: Int.random(in: 20...50))
        servers.append(newServer)
    }
    
    // Usuwanie serwera z listy, np. przy przesunięciu palcem
    func deleteServer(at offsets: IndexSet) {
        servers.remove(atOffsets: offsets)
    }
    
    // Ręczne odświeżenie danych wybranego serwera
    func refreshData(for serverId: String) {
        loadLocalData()
    }
}
