import XCTest
@testable import VulcanCore

final class URLPolicyTests: XCTestCase {

    func testSiteLinksStayInside() {
        XCTAssertTrue(URLPolicy.isInternal(URL(string: "https://vulcao.org/")))
        XCTAssertTrue(URLPolicy.isInternal(URL(string: "https://www.vulcao.org/rede/")))
        XCTAssertTrue(URLPolicy.isInternal(URL(string: "https://vulcao.org/videos/10.12/")))
    }

    func testOtherSitesGoOutside() {
        XCTAssertFalse(URLPolicy.isInternal(URL(string: "https://example.com/")))
        XCTAssertFalse(URLPolicy.isInternal(URL(string: "https://vulcao.org.example.com/")))
        XCTAssertFalse(URLPolicy.isInternal(nil))
    }

    func testSchemes() {
        XCTAssertTrue(URLPolicy.isExternalScheme(URL(string: "mailto:contato@vulcao.org")))
        XCTAssertTrue(URLPolicy.isExternalScheme(URL(string: "tel:+5519999148596")))
        XCTAssertFalse(URLPolicy.isExternalScheme(URL(string: "https://vulcao.org/")))
    }
}
