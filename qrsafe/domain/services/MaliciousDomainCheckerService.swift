import Foundation

struct MaliciousDomainCheckerService: URLChecking {
    nonisolated init() {}
    
    nonisolated func check(url: ParsedURL) -> String? {
        guard
            let fileURL = Bundle.main.url(
                forResource: "malicious-domains",
                withExtension: "json"
            ), let data = try? Data(contentsOf: fileURL),
            let domains = try? JSONDecoder().decode([String].self, from: data)
        else {
            return nil
        }
        let maliciousDomains = Set(domains)
        let host = url.host.lowercased()
        
        let matchedDomains = maliciousDomains.filter { host == $0 || host.hasSuffix("." + $0) }
        
        if !matchedDomains.isEmpty {
           return "known malicious domain \(matchedDomains.first ?? "")"
        }
        
        return nil
    }
}
