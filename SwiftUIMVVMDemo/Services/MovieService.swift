import Foundation


/// Defines movie fetching capability.
protocol MovieServiceProtocol
{

    /// Fetches movie data.
    ///
    /// - Returns:
    /// Array of movies.
    ///
    /// - Throws:
    /// Networking or decoding errors.
    ///
    func fetchMovies() async throws -> [Movie]
}


/// Handles remote API communication.
final class MovieService: MovieServiceProtocol
{
    /// Retrieves movies from remote endpoint.
    ///
    /// - Returns: Transformed movie list.
    ///
    func fetchMovies() async throws -> [Movie]
    {

        let url = URL( string: "https://jsonplaceholder.typicode.com/posts")

        guard let finalUrl = url  else { return [] }
        let (data, _) = try await URLSession.shared.data(from: finalUrl)

        let posts = try JSONDecoder().decode([PostDTO].self, from: data)

        return posts.map
        {
            Movie(
                id: $0.id,
                title: $0.title.capitalized,
                overview: $0.body
            )
        }
    }
}


/// Internal API DTO.
private struct PostDTO: Codable
{

    let id: Int
    let title: String
    let body: String
}
