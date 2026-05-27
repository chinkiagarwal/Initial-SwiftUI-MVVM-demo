import Foundation

/// Response object used for decoding movie list data.
struct MovieResponse: Codable
{
    let results: [Movie]
}

/// Represents a movie displayed in the application.
struct Movie: Codable, Identifiable
{
    /// Unique identifier.
    let id: Int
    /// Movie title.
    let title: String
    /// Description shown on detail screen.
    let overview: String
}
