import Foundation
import SwiftUI

struct TurfwayEntryScreen: View {
    @StateObject private var loader: TurfwayWebLoader

    init(loader: TurfwayWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            TurfwayWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                TurfwayProgressIndicator(value: percent)
            case .failure(let err):
                TurfwayErrorIndicator(err: err)
            case .noConnection:
                TurfwayOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct TurfwayProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            TurfwayLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct TurfwayErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct TurfwayOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
