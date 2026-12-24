import ScrechKit

struct TopicHStack: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Arranges views horizontally in a single row")
            
            CodeBlockView(.hStack)
        }
    }
}

#Preview {
    TopicHStack()
        .darkSchemePreferred()
}
