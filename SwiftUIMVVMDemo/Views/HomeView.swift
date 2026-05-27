import SwiftUI


/// Main application screen.
struct HomeView: View
{

    /// View state holder.
    @StateObject private var vm = HomeViewModel()

    var body: some View
    {
        NavigationStack
        {
            content.navigationTitle("Movie Explorer")
        }
        .task { await vm.load() }
    }

    /// Handles screen states.
    @ViewBuilder
    private var content: some View
    {
        if vm.isLoading
        {
            ProgressView()
        }
        else if let error = vm.errorMessage
        {
            errorView(error)
        }
        else
        {
            movieList
        }
    }

    /// Movie list.
    private var movieList: some View
    {
        List( vm.movies)
        { movie in
            NavigationLink
            {
                DetailView(movie: movie)
            }
            label:
            {
                Text(movie.title)
            }
        }
    }

    /// Error screen.
    private func errorView(_ message: String) -> some View
    {
        VStack
        {
            Text(message)
            Button("Retry")
            {
                Task { await vm.load() }
            }
        }
    }
}
