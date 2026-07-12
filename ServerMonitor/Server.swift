import Foundation

// Struktura reprezentująca pojedynczy serwer na liście
struct Server: Identifiable, Codable {
    var id: String { ipAddress }
    var name: String
    var ipAddress: String
    var diskUsage: Int
    var ramUsage: Int
}
