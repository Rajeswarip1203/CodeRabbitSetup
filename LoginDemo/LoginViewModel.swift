import Foundation

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var isPasswordVisible = false
    @Published var isLoading = false
    @Published var isLoggedIn = false
    @Published var emailError: String?
    @Published var passwordError: String?
    @Published var authError: String?

    private let authService: AuthServicing

    init(authService: AuthServicing = MockAuthService()) {
        self.authService = authService
    }

    func signIn() async {
        clearErrors()
        isLoggedIn = false

        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)

        guard validate(email: trimmedEmail, password: password) else {
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            try await authService.signIn(email: trimmedEmail, password: password)
            isLoggedIn = true
        } catch let error as AuthError {
            authError = error.errorDescription
        } catch {
            authError = "Something went wrong. Please try again."
        }
    }

    private func clearErrors() {
        emailError = nil
        passwordError = nil
        authError = nil
    }

    private func validate(email: String, password: String) -> Bool {
        var isValid = true

        if email.isEmpty {
            emailError = "Email is required."
            isValid = false
        } else if !email.contains("@") || !email.contains(".") {
            emailError = "Enter a valid email address."
            isValid = false
        }

        if password.isEmpty {
            passwordError = "Password is required."
            isValid = false
        } else if password.count < 6 {
            passwordError = "Password must be at least 6 characters."
            isValid = false
        }

        return isValid
    }
}
