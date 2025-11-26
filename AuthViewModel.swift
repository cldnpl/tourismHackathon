import Foundation
import FirebaseAuth
import FirebaseFirestore
import Combine

// 1. Definiamo lo stato di autenticazione per guidare l'UI
enum AuthState {
    case signedOut
    case signedIn
    case error(String)
    case loading
}

final class AuthViewModel: ObservableObject {
    
    // Lo stato pubblicato che la vista (AuthenticationView) osserverà
    @Published var state: AuthState = .loading
    @Published var user: User?
    
    init() {
        // ... (Il listener è corretto)
        Auth.auth().addStateDidChangeListener { [weak self] _, user in
            guard let self = self else { return }
            self.user = user
            self.state = user != nil ? .signedIn : .signedOut
        }
    }
    
    // MARK: - Sign Up (Registrazione)
    func signUp(email: String, password: String) {
        // ... (La logica è corretta)
        guard password.count >= 6 else {
            self.state = .error("La password deve contenere almeno 6 caratteri.")
            return
        }
        self.state = .loading
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            guard let self = self else { return }
            if let error = error {
                print("ERRORE REGISTRAZIONE: \(error.localizedDescription)")
                self.state = .error(error.localizedDescription)
                return
            }
        }
    }
    
    // MARK: - Sign In (Accesso)
    func signIn(email: String, password: String) {
        // ... (La logica è corretta)
        self.state = .loading
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            guard let self = self else { return }
            if let error = error {
                print("ERRORE LOGIN: \(error.localizedDescription)")
                self.state = .error("Accesso fallito. Credenziali non valide.")
                return
            }
        }
    }
    
    // MARK: - Sign Out (Disconnessione)
    func signOut() {
        // ... (La logica è corretta)
        do {
            try Auth.auth().signOut()
        } catch let signOutError as NSError {
            print("Errore durante il logout: \(signOutError)")
            self.state = .error("Impossibile disconnettersi. Riprova.")
        }
    }
}
