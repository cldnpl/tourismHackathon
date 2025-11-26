//
//  ContentView.swift
//  tourismAccessible
//
//  Created by Claudia Napolitano on 26/11/25.
//

import SwiftUI

struct WhoReView: View {
    var body: some View {
        // La VStack esterna allinea tutti gli elementi dall'alto (.top)
        VStack {
            // MARK: - Sezione Superiore (Icona e Titolo)
            VStack(spacing: 10) { // Un po' di spazio tra icona e testo
                Image(systemName: "person.crop.circle") // Ho usato "person.crop.circle" per un'icona più pertinente
                    .resizable() // Permette di ridimensionare l'immagine
                    .aspectRatio(contentMode: .fit) // Mantiene le proporzioni
                    .frame(width: 100, height: 100) // Dimensione desiderata
                    .foregroundColor(.blue) // Colore blu per l'icona
                
                Text("Who are you?")
                    .font(.largeTitle) // Utilizzo .largeTitle per un titolo grande
                    .fontWeight(.bold) // Grassetto
                    .foregroundColor(.primary) // Colore del testo primario (si adatta al tema scuro/chiaro)
            }
            // Aggiungiamo un po' di spazio sotto l'intestazione
            .padding(.bottom, 50)

            // MARK: - Sezione Bottoni
            VStack(spacing: 20) { // Spazio tra i bottoni
                Button(action: {
                    // Logica per quando l'utente sceglie "Volunteer"
                    print("Volunteer selected")
                }) {
                    Label("Volunteer", systemImage: "person.badge.plus.fill") // Icona SF Symbols per volunteer
                        .font(.title2) // Dimensione del font per il testo del bottone
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity) // Il bottone si espande orizzontalmente
                        .padding()
                        .background(Color.blue) // Sfondo blu
                        .foregroundColor(.white) // Testo bianco
                        .cornerRadius(15) // Bordi arrotondati
                }
                
                Button(action: {
                    NavigationLink(destination: UserAuthView)
                    print("User selected")
                }) {
                    Label("User", systemImage: "person.fill") // Icona SF Symbols per user
                        .font(.title2)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
            }
            .padding(.horizontal) // Padding orizzontale per i bottoni
            
            Spacer() // Spinge tutto il contenuto verso l'alto
        }
        .padding(.top, 250) // Padding generale dall'alto per l'intera vista, se necessario
        .frame(maxWidth: .infinity, maxHeight: .infinity) // Occupa tutto lo spazio disponibile
        .background(Color.white) // Sfondo generale della vista (o .clear per lasciare trasparente)
        .ignoresSafeArea() // Se vuoi che lo sfondo si estenda sotto la "notch"
    }
}

#Preview {
    WhoReView()
}
