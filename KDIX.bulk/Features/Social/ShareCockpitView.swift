import SwiftUI

struct ShareCockpitView: View {
    @Environment(\.dismiss) var dismiss
    let routineName: String
    let driverName: String
    let totalVolume: Int
    let totalTime: String
    let themeColor: Color
    
    @State private var selectedStyle: ShareStyle = .classic
    @State private var showCameraShare = false
    
    @State private var capturedPhoto: UIImage? = nil
    @State private var photoOffset: CGSize = .zero
    @State private var photoScale: CGFloat = 1.0
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 15) {
                        VStack(spacing: 8) {
                            Text("PREVIEW").font(.system(size: 10, weight: .black, design: .monospaced)).foregroundColor(.gray)
                            
                            ZStack(alignment: .bottomTrailing) {
                                if let photo = capturedPhoto {
                                    let screenBounds = UIScreen.main.bounds
                                    let aspectRatio = screenBounds.height / screenBounds.width
                                    let previewWidth: CGFloat = 240 
                                    
                                    CompositeShareView(
                                        photo: photo,
                                        totalTime: totalTime,
                                        totalVolume: totalVolume,
                                        themeColor: themeColor,
                                        offset: photoOffset,
                                        scale: photoScale
                                    )
                                    .scaleEffect(previewWidth / screenBounds.width)
                                    .frame(width: previewWidth, height: previewWidth * aspectRatio)
                                    .clipped()
                                } else {
                                    ShareResultImageView(
                                        routineName: routineName,
                                        driverName: driverName,
                                        totalVolume: totalVolume,
                                        totalTime: totalTime,
                                        themeColor: themeColor,
                                        style: selectedStyle
                                    )
                                    .scaleEffect(0.5)
                                    .frame(width: 260, height: 260)
                                }
                            }
                            .background(Color.black)
                            .cornerRadius(12)
                            .shadow(color: .black.opacity(0.5), radius: 15, y: 8)
                        }
                        .padding(.top, 10)
                        
                        if capturedPhoto == nil {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("SELECT STYLE").font(.system(size: 10, weight: .black, design: .monospaced)).foregroundColor(.gray).padding(.horizontal, 24)
                                
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 12) {
                                        Button {
                                            showCameraShare = true
                                            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                                        } label: {
                                            VStack(spacing: 4) {
                                                Image(systemName: "camera.shutter.button.fill")
                                                Text("PHOTO").font(.system(size: 8, weight: .black))
                                            }
                                            .foregroundColor(.white)
                                            .frame(width: 54, height: 40)
                                            .background(LinearGradient(colors: [.orange, .red], startPoint: .topLeading, endPoint: .bottomTrailing))
                                            .cornerRadius(8)
                                        }
                                        
                                        ForEach(ShareStyle.allCases) { style in
                                            Button {
                                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                                    selectedStyle = style
                                                }
                                                UIImpactFeedbackGenerator(style: .light).impactOccurred()
                                            } label: {
                                                Text(style.rawValue)
                                                    .font(.system(size: 10, weight: .black, design: .monospaced))
                                                    .foregroundColor(selectedStyle == style ? .black : .white)
                                                    .padding(.horizontal, 16)
                                                    .padding(.vertical, 8)
                                                    .background(selectedStyle == style ? themeColor : Color.white.opacity(0.1))
                                                    .cornerRadius(8)
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                        } else {
                            Button {
                                showCameraShare = true
                            } label: {
                                HStack {
                                    Image(systemName: "arrow.triangle.2.circlepath")
                                    Text("RETAKE PHOTO").font(.system(size: 12, weight: .bold))
                                }
                                .foregroundColor(.white.opacity(0.7))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(Color.white.opacity(0.05))
                                .cornerRadius(20)
                            }
                        }
                        
                        Spacer(minLength: 30)
                        
                        let image = Image(uiImage: renderShareImage())
                        ShareLink(item: image, preview: SharePreview(routineName, image: image)) {
                            HStack(spacing: 12) {
                                Image(systemName: "square.and.arrow.up")
                                Text("SHARE").font(.system(size: 16, weight: .black, design: .rounded))
                            }
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(themeColor)
                            .cornerRadius(16)
                            .padding(.horizontal, 24)
                        }
                        .padding(.bottom, 30)
                    }
                }
            }
            .navigationTitle("SHARE RESULT")
            .fullScreenCover(isPresented: $showCameraShare) {
                ShareToSNSView(
                    totalTime: totalTime,
                    totalVolume: totalVolume,
                    routineName: routineName,
                    themeColor: themeColor,
                    onComplete: { photo, offset, scale in
                        self.capturedPhoto = photo
                        self.photoOffset = offset
                        self.photoScale = scale
                    }
                )
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("CLOSE") { dismiss() }.foregroundColor(.white).font(.system(size: 14, weight: .bold))
                }
            }
        }
    }
    
    @MainActor private func renderShareImage() -> UIImage {
        let viewToRender: AnyView
        if let photo = capturedPhoto {
            viewToRender = AnyView(
                CompositeShareView(
                    photo: photo,
                    totalTime: totalTime,
                    totalVolume: totalVolume,
                    themeColor: themeColor,
                    offset: photoOffset,
                    scale: photoScale
                )
            )
        } else {
            viewToRender = AnyView(
                ShareResultImageView(
                    routineName: routineName,
                    driverName: driverName,
                    totalVolume: totalVolume,
                    totalTime: totalTime,
                    themeColor: themeColor,
                    style: selectedStyle
                )
            )
        }
        
        let renderer = ImageRenderer(content: viewToRender)
        renderer.scale = 3.0 
        
        return renderer.uiImage ?? UIImage()
    }
}
