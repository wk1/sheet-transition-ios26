import SwiftUI

private struct ApplyMatchedTransitionSource: ViewModifier {
    let id: String
    let namespace: Namespace.ID

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content.matchedTransitionSource(id: id, in: namespace)
        } else {
            content
        }
    }
}

struct ContentView: View {
    @Namespace private  var nameSpace
    @State private var sheetPresented = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 60) {
                Image(systemName: "heart.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.red)
                Image(systemName: "heart.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.orange)
                Image(systemName: "heart.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.indigo)
            }
            .navigationTitle("Test")
            .toolbar {
                if #available(iOS 26.0, *) {
                    ToolbarSpacer(.flexible, placement: .bottomBar)
                } else {
                    ToolbarItem(placement: .bottomBar) { Spacer(minLength: 0) }
                }
                ToolbarItem(placement: .bottomBar) {
                    Button {
                        sheetPresented = true
                    } label: {
                        Image(systemName: "ellipsis")
                    }
                    .modifier(ApplyMatchedTransitionSource(id: "ell", namespace: nameSpace))
                }
            }
        }
        .sheet(isPresented: $sheetPresented) {
            if #available(iOS 26.0, *) {
                ChildView(sheetIsPresented: $sheetPresented)
                    .presentationDetents([.medium, .large])
                    .navigationTransition(.zoom(sourceID: "ell", in: nameSpace))
            } else {
                ChildView(sheetIsPresented: $sheetPresented)
                    .presentationDetents([.medium, .large])
            }
        }
    }
    
    struct ChildView: View {
        @Binding var sheetIsPresented: Bool
        
        var body: some View {
            NavigationStack {
                VStack {
                    Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit.Lorem ipsum dolor sit amet, consectetur adipiscing elit.Lorem ipsum dolor sit amet, consectetur adipiscing elit.Lorem ipsum dolor sit amet, consectetur adipiscing elit.Lorem ipsum dolor sit amet, consectetur adipiscing elit.Lorem ipsum dolor sit amet, consectetur adipiscing elit.")
                }
                .padding()
                .navigationTitle("Subview")
                .toolbar {
                    Button {
                        sheetIsPresented = false
                        
                    } label: {
                        Image(systemName: "checkmark")
                    }
                }
            }
        }
    }
}

