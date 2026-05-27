import SwiftUI


/// Displays movie details.
struct DetailView: View
{
    /// Selected movie.
    let movie: Movie

    var body: some View
    {
        ScrollView
        {
            VStack(alignment: .leading)
            {
                Text(movie.title)
                    .font(.largeTitle)
                Text(movie.overview)
            }
            .padding()
        }
    }
}
