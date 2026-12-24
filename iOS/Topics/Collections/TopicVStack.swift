import ScrechKit

struct TopicVStack: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Arranges views vertically in a single column")
            
            CodeBlockView(.vStack)
        }
    }
}

#Preview {
    TopicVStack()
        .darkSchemePreferred()
}
