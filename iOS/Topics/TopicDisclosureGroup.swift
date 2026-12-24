import ScrechKit

struct TopicDisclosureGroup<Content: View>: View {
    private let title: LocalizedStringKey
    private let content: () -> Content
    
    init(
        _ title: LocalizedStringKey,
        isExpanded: Bool = false,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.content = content
        _isExpanded = State(initialValue: isExpanded)
    }
    
    @State private var isExpanded = true
    
    var body: some View {
#if os(tvOS)
        Text(title)
            .title3(.semibold, design: .rounded)
            .foregroundStyle(.foreground)
        
        VStack(spacing: 20, content: content)
            .padding(5)
#else
        DisclosureGroup(isExpanded: $isExpanded) {
            VStack(spacing: 20, content: content)
                .padding(5)
        } label: {
            Text(title)
                .title3(.semibold, design: .rounded)
                .foregroundStyle(.foreground)
        }
#endif
    }
}

#Preview {
    TopicDisclosureGroup("Preview", isExpanded: true) {
        Text("Preview")
    }
    .darkSchemePreferred()
}
