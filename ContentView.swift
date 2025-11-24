import SwiftUI

private struct ApplyMatchedTransitionSource: ViewModifier {
    let id: String
    let namespace: Namespace.ID
    @Binding var simulatePreIOS26: Bool
    
    func body(content: Content) -> some View {
        if #available(iOS 26.0, *), !simulatePreIOS26 {
            content.matchedTransitionSource(id: id, in: namespace)
        } else {
            content
        }
    }
}

struct ContentView: View {
    @Namespace private  var nameSpace
    @State private var sheetPresented = false
    @State private var simulatePreIOS26 = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 60) {
                Image(systemName: "shoeprints.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.red)
                Image(systemName: "shoeprints.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.orange)
                Image(systemName: "shoeprints.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.indigo)
            }
            .navigationTitle("Test")
            .toolbar {
                if #available(iOS 26.0, *) {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            simulatePreIOS26.toggle()
                        } label: {
                            Text("iOS26")
                                .fontWeight(.black)
                                .strikethrough(simulatePreIOS26, pattern: .solid, color: .red)
                        }
                        .accessibilityLabel("Simulate pre-iOS 26 toolbar behavior")
                    }
                }
                if #available(iOS 26.0, *), !simulatePreIOS26 {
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
                    .modifier(ApplyMatchedTransitionSource(id: "ell", namespace: nameSpace, simulatePreIOS26: $simulatePreIOS26))
                }
            }
        }
        .sheet(isPresented: $sheetPresented) {
            if #available(iOS 26.0, *), !simulatePreIOS26 {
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

