import SwiftUI

struct TwoWeekCalendarView: View {
    @State private var selectedDate: Date? = nil
    private let calendar: Calendar
    private let dayFormatter: DateFormatter
    private let weekdaySymbols: [String]
    private let dates: [Date]

    init(referenceDate: Date = Date()) {
        var cal = Calendar.current
        cal.firstWeekday = 1
        self.calendar = cal

        let df = DateFormatter()
        df.locale = Locale.current
        df.calendar = cal
        df.dateFormat = "d"
        self.dayFormatter = df

        let symbols = cal.shortWeekdaySymbols.map { $0 }
        self.weekdaySymbols = symbols

        let startOfWeek: Date
        if let s = cal.date(from: cal.dateComponents([.yearForWeekOfYear, .weekOfYear], from: referenceDate)) {
            startOfWeek = s
        } else {
            startOfWeek = cal.startOfDay(for: referenceDate)
        }

        var arr: [Date] = []
        for offset in 0..<14 {
            if let d = cal.date(byAdding: .day, value: offset, to: startOfWeek) {
                arr.append(d)
            }
        }
        self.dates = arr
    }

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                ForEach(weekdaySymbols, id: \.self) { symbol in
                    Text(symbol.prefix(3).uppercased())
                        .font(.caption)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.white.opacity(0.9))
                }
            }

            VStack(spacing: 8) {
                ForEach(0..<2, id: \.self) { row in
                    HStack(spacing: 8) {
                        ForEach(0..<7, id: \.self) { col in
                            let idx = row * 7 + col
                            if idx < dates.count {
                                dayCell(for: dates[idx])
                            } else {
                                Spacer()
                            }
                        }
                    }
                }
            }
        }
        .padding()
//        .background(.black.opacity(0.15))
        .cornerRadius(12)
    }

    @ViewBuilder
    private func dayCell(for date: Date) -> some View {
        let dayString = dayFormatter.string(from: date)
        let isToday = calendar.isDateInToday(date)
        let isSelected = selectedDate.flatMap { calendar.isDate($0, inSameDayAs: date) } ?? false

        Button {
            if let sel = selectedDate, calendar.isDate(sel, inSameDayAs: date) {
                selectedDate = nil
            } else {
                selectedDate = date
            }
        } label: {
            Text(dayString)
                .font(.body)
                .fontWeight(.semibold)
                .frame(width: 44, height: 44)
                .background(cellBackground(isToday: isToday,
                                           isSelected: isSelected))
                .foregroundColor(textColor(isToday: isToday,
                                           isSelected: isSelected))
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(
                            isToday && !isSelected
                            ? Color.white.opacity(0.6)
                            : Color.clear,
                            lineWidth: 1
                        )
                )
        }
    }

    private func cellBackground(isToday: Bool, isSelected: Bool) -> Color {
        if isSelected {
            return Color.white.opacity(0.2)
        } else if isToday {
            return Color.white.opacity(0.08)
        } else {
            return Color.clear
        }
    }

    private func textColor(isToday: Bool, isSelected: Bool) -> Color {
        if isSelected {
            return Color.white
        } else if isToday {
            return Color.white
        } else {
            return Color.white.opacity(0.9)
        }
    }
}

@ViewBuilder
private func TextString(_ text: String) -> some View {
    Text("Logs calendar")
      .foregroundColor(.red)
      .background(Color.yellow)
      .border(Color.purple)
}

struct TwoWeekCalendarView_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            VStack(alignment: .leading) {
                TextString("Preview")
                TwoWeekCalendarView()
                    .padding()
                    .frame(maxWidth: 420)
                Spacer()
            }
        }
        .previewInterfaceOrientation(.portrait)
    }
}
