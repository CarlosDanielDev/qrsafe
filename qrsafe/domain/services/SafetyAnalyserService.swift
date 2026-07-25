import Foundation

actor SafetyAnalyserService {
    private let checkers: [URLChecking]

    init(
        checkers: [URLChecking] = [
            HTTPSCheckerService(),
            IPHostCheckerService(),
            ShortenerCheckerService(),
            SuspiciousTLDCheckerService(),
            SubdomainDepthCheckerService(),
            HomographCheckerService(),
            PhishingKeywordCheckerService(),
            MaliciousDomainCheckerService(),
        ]
    ) {
        self.checkers = checkers
    }

    func analyze(parsed: ParsedURL) async -> SafetyReport {
        let isTrustedDomain =
            TrustedDomainService()
            .isTrusted(url: parsed)

        if isTrustedDomain {
            return SafetyReport(parsedUrl: parsed, findings: [])
        }

        let findings = checkers.compactMap { $0.check(url: parsed) }

        return SafetyReport(parsedUrl: parsed, findings: findings)
    }
}
