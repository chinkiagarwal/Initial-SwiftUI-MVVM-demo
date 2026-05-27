import Foundation
import SwiftUI
import Combine


/// Manages UI state for Home screen.
@MainActor
final class HomeViewModel: ObservableObject
{
    /// Movies rendered in UI.
    @Published var movies: [Movie] = []

    /// Indicates loading state.
    @Published var isLoading = false

    /// Error shown to user.
    @Published var errorMessage: String?

    /// Data provider.
    private let service: MovieServiceProtocol


    /// Creates ViewModel.
    ///
    /// - Parameter :
    ///  - service: Service dependency.
    ///
    init(service: MovieServiceProtocol = MovieService())
    {
        self.service = service
    }

    /// Loads movie data.
    ///
    /// Updates:
    /// - loading state
    /// - success state
    /// - error state
    ///
    func load() async
    {
        isLoading = true
        errorMessage = nil

        defer
        {
            isLoading = false
        }
        do
        {
            movies = try await service.fetchMovies()
        }
        catch
        {
            errorMessage = error.localizedDescription
        }
    }
}
