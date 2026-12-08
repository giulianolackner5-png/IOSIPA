import SwiftUI

struct AppItem: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
    let description: String
}

struct ContentView: View {
    @State private var selectedApp: AppItem? = nil
    @State private var currentTime = Date()
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    let apps: [AppItem] = [
        AppItem(name: "Terminal", icon: "terminal.fill", color: .green, description: "MonOS Kernel v0.1-beta\nStatut : Opérationnel\n> Système prêt."),
        AppItem(name: "Fichiers", icon: "folder.fill", color: .blue, description: "Stockage virtuel : 128 Go disponibles\nDossiers : Documents, Système, Bêta"),
        AppItem(name: "Notes", icon: "note.text", color: .yellow, description: "Notes de version Bêta 1 :\n- Interface Glassmorphism\n- Dock dynamique\n- Fenêtres modales"),
        AppItem(name: "Réglages", icon: "gearshape.fill", color: .gray, description: "Version de l'OS : 1.0 Bêta\nMode : Sandboxed IPA\nArchitecture : arm64")
    ]

    var body: some View {
        ZStack {
            // Fond d'écran dégradé moderne
            LinearGradient(
                gradient: Gradient(colors: [Color(red: 0.08, green: 0.1, blue: 0.25), Color(red: 0.25, green: 0.08, blue: 0.35), .black]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 25) {
                // Barre d'état supérieure
                HStack {
                    Text("MonOS Bêta")
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                    Spacer()
                    Text(currentTime, style: .time)
                        .font(.caption.monospacedDigit().bold())
                }
                .padding(.horizontal)
                .padding(.top, 10)

                // Widget d'accueil
                VStack(alignment: .leading, spacing: 6) {
                    Text("Bienvenue sur la Bêta")
                        .font(.title2.bold())
                    Text("Interface système fluide propulsée par SwiftUI.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                .padding(.horizontal)

                // Grille d'applications
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 80), spacing: 20)], spacing: 25) {
                    ForEach(apps) { app in
                        Button {
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                                selectedApp = app
                            }
                        } label: {
                            VStack(spacing: 8) {
                                Image(systemName: app.icon)
                                    .font(.system(size: 28))
                                    .foregroundStyle(.white)
                                    .frame(width: 64, height: 64)
                                    .background(app.color.gradient)
                                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                                    .shadow(color: app.color.opacity(0.4), radius: 8, y: 4)
                                Text(app.name)
                                    .font(.caption.weight(.medium))
                                    .foregroundStyle(.white)
                            }
                        }
                    }
                }
                .padding(.horizontal)

                Spacer()

                // Dock flottant inférieur
                HStack(spacing: 25) {
                    ForEach(apps.prefix(3)) { app in
                        Button {
                            withAnimation(.spring()) { selectedApp = app }
                        } label: {
                            Image(systemName: app.icon)
                                .font(.title2)
                                .foregroundStyle(.white)
                                .frame(width: 50, height: 50)
                                .background(app.color.opacity(0.8))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                .padding(.bottom, 10)
            }

            // Fenêtre d'application ouverte
            if let app = selectedApp {
                Color.black.opacity(0.45)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation { selectedApp = nil }
                    }

                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Image(systemName: app.icon)
                            .foregroundStyle(app.color)
                        Text(app.name)
                            .font(.headline)
                        Spacer()
                        Button {
                            withAnimation { selectedApp = nil }
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    Divider()
                    Text(app.description)
                        .font(.system(.body, design: .monospaced))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Spacer()
                }
                .padding(20)
                .frame(maxWidth: 340, maxHeight: 380)
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                .shadow(radius: 20)
                .transition(.scale.combined(with: .opacity))
            }
        }
        .onReceive(timer) { input in
            currentTime = input
        }
    }
}
