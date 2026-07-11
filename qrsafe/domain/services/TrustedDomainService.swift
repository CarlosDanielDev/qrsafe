import Foundation

struct TrustedDomainService {
    nonisolated init() {}

    nonisolated func isTrusted(url: ParsedURL) -> Bool {
        guard
            let fileURL = Bundle.main.url(
                forResource: "trusted-domains",
                withExtension: "json"
            ), let data = try? Data(contentsOf: fileURL),
            let domains = try? JSONDecoder().decode([String].self, from: data)
        else {
            return false
        }

        let trustedDomains = Set(domains)
        let host = url.host.lowercased()

        return trustedDomains.contains {
            host == $0 || host.hasSuffix("." + $0)
        }
    }
}
