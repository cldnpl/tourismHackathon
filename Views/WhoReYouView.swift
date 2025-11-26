import SwiftUI

// Rinominiamo la struct seguendo le convenzioni (Upper Camel Case)
struct WhoReYouView: View {
    
    // Dobbiamo iniettare il ViewModel per passarlo alla prossima vista,
    // e per rispettare l'EnvironmentObject nel Preview.
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        VStack {
            // MARK: - Sezione Superiore (Icona e Titolo)
            VStack(spacing: 10) {
                Image(systemName: "person.crop.circle")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .foregroundColor(.blue)
                
                Text("Who are you?")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
            }
            .padding(.bottom, 50)

            // MARK: - Sezione Bottoni
            VStack(spacing: 20) {
                // Bottone "Volunteer"
                Button(action: {
                    print("Volunteer selected")
                    // [QUI] Logica per i Volontari
                }) {
                    Label("Volunteer", systemImage: "person.badge.plus.fill")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
                
                // Bottone "User" (USA NavigationLink)
                NavigationLink(destination: UserAuthView()) { // ⬅️ NAVIGA QUI
                    Label("User", systemImage: "person.fill")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .padding(.top, 150)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        // Nascondiamo la barra di navigazione in questa vista (opzionale)
        .navigationBarHidden(true)
    }
}

// ⚠️ DEVI usare la definizione AuthenticationView (quella con l'implementazione completa)
// La struct AuthView qui sotto è stata rimossa per evitare conflitti e confusioni.
// Assicurati che il tuo file AuthenticationView.swift sia corretto!


#Preview {
    // ⚠️ Il Preview deve essere avvolto in NavigationView e deve iniettare l'EnvironmentObject
    NavigationView {
        WhoReYouView()
            .environmentObject(AuthViewModel())
    }
}
