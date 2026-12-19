import PhotosUI
import SwiftUI

#if canImport(UIKit)
    import UIKit
#elseif canImport(AppKit)
    import AppKit
#endif

struct CaptureView: View {
    @State private var selectedItem: PhotosPickerItem?
    @State private var imageData: Data?
    @State private var isProcessing = false
    @State private var generatedArtwork: Artwork?

    private var previewImage: Image? {
        guard let imageData else { return nil }
        #if canImport(UIKit)
            return UIImage(data: imageData).map { Image(uiImage: $0) }
        #elseif canImport(AppKit)
            return NSImage(data: imageData).map { Image(nsImage: $0) }
        #else
            return nil
        #endif
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                if let previewImage {
                    previewImage
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    if isProcessing {
                        ProgressView("Generating metadata...")
                            .font(.azBody)
                    } else if let artwork = generatedArtwork {
                        MetadataEditor(artwork: artwork)
                    }
                } else {
                    ContentUnavailableView {
                        Label("Capture Artwork", systemImage: "camera.viewfinder")
                    } description: {
                        Text("Take a photo or choose from your library to add artwork.")
                    }
                }
            }
            .padding()
            .navigationTitle("Capture")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    PhotosPicker(selection: $selectedItem, matching: .images) {
                        Label("Choose", systemImage: "photo.on.rectangle")
                    }
                }
            }
            .onChange(of: selectedItem) { _, item in
                Task {
                    guard let data = try? await item?.loadTransferable(type: Data.self) else {
                        return
                    }
                    imageData = data
                    isProcessing = true
                    // Upload would happen here via ArtazzenAPI
                    isProcessing = false
                }
            }
        }
    }
}
