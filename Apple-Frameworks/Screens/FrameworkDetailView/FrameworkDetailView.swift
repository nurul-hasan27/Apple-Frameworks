//
//  rameworkDetailView.swift
//  Apple-Frameworks
//
//  Created by Nurul Hasan on 09/02/26.
//

import SwiftUI


struct FrameworkDetailView: View {
    
    var framework: Framework
//    @Binding var isShowingDetailView : Bool
    @State private var isShowingSafariView : Bool = false
    
    var body: some View {
        VStack {
//            XDismissButton(isShowingDetailView: $isShowingDetailView)
            
//            Spacer()
            
            FrameworkTitleView(framework: framework)
            
            Text(framework.description)
                .font(.body)
                .padding()
            
            Spacer()
            
            Button {
                isShowingSafariView = true
            } label: {
                Label("Learn More", systemImage: "book.fill")
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
            .foregroundColor(.yellow)
            .buttonBorderShape(.roundedRectangle(radius: 20))
            .tint(.red)
        }
        .fullScreenCover(isPresented: $isShowingSafariView, content: {
            SafariView(url: URL(string: framework.urlString) ?? URL(string: "www.apple.com")!)
        })
    }
}


struct FrameworkDetailView_Previews: PreviewProvider {
    static var previews: some View {
//        FrameworkDetailView(framework: MockData.sampleFramework, isShowingDetailView: .constant(false))
        FrameworkDetailView(framework: MockData.sampleFramework)
            .preferredColorScheme(.dark)
    }
}
