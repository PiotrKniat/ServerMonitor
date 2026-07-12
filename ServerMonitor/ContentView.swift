import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = ServerViewModel()
    
    // Zmienne do obsługi stanu interfejsu, dodawanie i wyszukiwanie
    @State private var showingAddServer = false
    @State private var newServerName = ""
    @State private var newServerIP = ""
    @State private var searchText = ""
    
    // Zwraca przefiltrowaną listę albo wszystkie serwery, jak pasek jest pusty
    var filteredServers: [Server] {
        if searchText.isEmpty {
            return viewModel.servers
        } else {
            return viewModel.servers.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.ipAddress.contains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationView {
            List {
                ForEach(filteredServers) { server in
                    NavigationLink(destination: ServerDetailView(viewModel: viewModel, server: server)) {
                        HStack(spacing: 15) {
                            
                            // Ikona statusu: czerwone jak obciążenie przekroczy 90%
                            Circle()
                                .fill(server.diskUsage > 90 || server.ramUsage > 90 ? Color.red : Color.green)
                                .frame(width: 12, height: 12)
                            
                            VStack(alignment: .leading) {
                                Text(server.name).font(.headline)
                                Text(server.ipAddress).font(.subheadline).foregroundColor(.gray)
                            }
                        }
                    }
                }
                .onDelete(perform: viewModel.deleteServer)
            }
            .navigationTitle("Moje Serwery")
            .searchable(text: $searchText, prompt: "Szukaj serwera lub IP...")
            .refreshable {
                // Odświeżanie listy pociągnięciem w dół
                viewModel.loadLocalData()
            }
            .toolbar {
                Button("Dodaj") {
                    showingAddServer = true
                }
            }
            .sheet(isPresented: $showingAddServer) {
                // Formularz dodawania nowego serwera
                VStack(spacing: 20) {
                    Text("Dodaj nowy serwer").font(.title2).bold()
                    
                    TextField("Nazwa (np. Ubuntu-Test)", text: $newServerName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    TextField("Adres IP (np. 192.168.1.100)", text: $newServerIP)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    Button("Zapisz maszynę") {
                        // Dodajemy tylko jak pola nie są puste
                        if !newServerName.isEmpty && !newServerIP.isEmpty {
                            viewModel.addServer(name: newServerName, ip: newServerIP)
                            newServerName = ""
                            newServerIP = ""
                            showingAddServer = false
                        }
                    }
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .padding()
            }
        }
    }
}

struct ServerDetailView: View {
    @ObservedObject var viewModel: ServerViewModel
    var server: Server
    
    var body: some View {
        VStack(spacing: 30) {
            Text(server.name).font(.largeTitle).bold()
            Text("IP: \(server.ipAddress)").font(.title3).foregroundColor(.gray)
            
            // Paski postępu dla zużycia zasobów
            VStack(alignment: .leading, spacing: 12) {
                Text("Zajętość dysku: \(server.diskUsage)%")
                ProgressView(value: Double(server.diskUsage), total: 100.0)
                    .accentColor(server.diskUsage > 90 ? .red : .blue)
                
                Text("Obciążenie RAM: \(server.ramUsage)%")
                ProgressView(value: Double(server.ramUsage), total: 100.0)
                    .accentColor(server.ramUsage > 90 ? .red : .blue)
            }
            .padding()
            
            // Przycisk do ręcznego przeładowania danych
            Button("Odśwież parametry") {
                viewModel.refreshData(for: server.id)
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Szczegóły")
        .navigationBarTitleDisplayMode(.inline)
    }
}
