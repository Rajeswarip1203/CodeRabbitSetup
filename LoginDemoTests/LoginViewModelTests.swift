import XCTest
@testable import LoginDemo

@MainActor
final class LoginViewModelTests: XCTestCase {
    func testSignInSucceedsWithValidCredentials() async {
        let viewModel = LoginViewModel(authService: TestAuthService(result: .success(())))
        viewModel.email = "user@example.com"
        viewModel.password = "password123"

        await viewModel.signIn()

        XCTAssertTrue(viewModel.isLoggedIn)
        XCTAssertNil(viewModel.authError)
        XCTAssertNil(viewModel.emailError)
        XCTAssertNil(viewModel.passwordError)
    }

    func testSignInFailsWhenEmailIsInvalid() async {
        let viewModel = LoginViewModel(authService: TestAuthService(result: .success(())))
        viewModel.email = "invalid-email"
        viewModel.password = "password123"

        await viewModel.signIn()

        XCTAssertFalse(viewModel.isLoggedIn)
        XCTAssertEqual(viewModel.emailError, "Enter a valid email address.")
    }

    func testSignInFailsWhenPasswordIsTooShort() async {
        let viewModel = LoginViewModel(authService: TestAuthService(result: .success(())))
        viewModel.email = "user@example.com"
        viewModel.password = "123"

        await viewModel.signIn()

        XCTAssertFalse(viewModel.isLoggedIn)
        XCTAssertEqual(viewModel.passwordError, "Password must be at least 6 characters.")
    }

    func testSignInShowsServiceError() async {
        let viewModel = LoginViewModel(authService: TestAuthService(result: .failure(AuthError.invalidCredentials)))
        viewModel.email = "user@example.com"
        viewModel.password = "password123"

        await viewModel.signIn()

        XCTAssertFalse(viewModel.isLoggedIn)
        XCTAssertEqual(viewModel.authError, "The email or password is incorrect.")
    }
}

private struct TestAuthService: AuthServicing {
    let result: Result<Void, Error>

    func signIn(email: String, password: String) async throws {
        try result.get()
    }
}
