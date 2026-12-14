import Foundation

extension Locale {
    /// 날짜 글자는 기기 언어와 상관없이 한국어로 쓴다
    static let korean = Locale(identifier: "ko_KR")
}

extension FormatStyle where Self == Date.FormatStyle {
    /// "11월 14일 19:05". 마지막 동기화 시각에 쓴다.
    static var syncStamp: Date.FormatStyle {
        Date.FormatStyle(locale: .korean).month().day().hour(.twoDigits(amPM: .omitted)).minute()
    }
}

extension Calendar {
    /// "yyyy-MM-dd"(뒤에 시각이 붙어도 된다)를 이 달력의 그날 0시로 바꾼다. 읽지 못하면 nil.
    func date(fromDay text: some StringProtocol) -> Date? {
        let parts = text.prefix(10).split(separator: "-").compactMap { Int($0) }
        guard parts.count == 3 else { return nil }
        return date(from: DateComponents(year: parts[0], month: parts[1], day: parts[2]))
    }
}
