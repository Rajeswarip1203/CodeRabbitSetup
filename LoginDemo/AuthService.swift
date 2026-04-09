import Foundation

protocol AuthServicing {
    func signIn(email: String, password: String) async throws
}

enum AuthError: LocalizedError, Equatable {
    case invalidCredentials
    case networkUnavailable

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "The email or password is incorrect."
        case .networkUnavailable:
            return "No internet connection. Try again."
        }
    }
}

struct MockAuthService: AuthServicing {
    func signIn(email: String, password: String) async throws {
        try await Task.sleep(for: .seconds(1))

        if email.lowercased() == "offline@example.com" {
            throw AuthError.networkUnavailable
        }

        if email.lowercased() == "user@example.com", password == "password123" {
            return
        }

        throw AuthError.invalidCredentials
    }
}
