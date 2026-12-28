import Foundation

/// Where a tapped link should go.
///
/// The app is a shell around vulcao.org: links that belong to the observatory
/// stay inside the web view, everything else opens in the system browser so the
/// site never becomes a frame for the wider web.
public enum URLPolicy {

    public static let home = URL(string: "https://vulcao.org/")!

    private static let internalHosts: Set<String> = ["vulcao.org", "www.vulcao.org"]

    public static func isInternal(_ url: URL?) -> Bool {
        guard let host = url?.host?.lowercased() else { return false }
        return internalHosts.contains(host)
    }

    public static func isExternalScheme(_ url: URL?) -> Bool {
        guard let scheme = url?.scheme?.lowercased() else { return false }
        return !scheme.isEmpty && scheme != "http" && scheme != "https"
    }
}
