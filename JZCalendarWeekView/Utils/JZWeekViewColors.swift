//
//  JZWeekViewColors.swift
//  JZCalendarWeekView
//
//  Created by Jeff Zhang on 29/3/18.
//  Copyright © 2018 Jeff Zhang. All rights reserved.
//

import UIKit

/// Colors used by the week view.
///
/// All default colors are dynamic: on iOS 13+ they automatically switch between
/// a light and a dark variant according to the current `userInterfaceStyle`.
/// On iOS 12 and earlier the light variant is always used.
///
/// You can override any color (e.g. to match your app's theme) **before** the
/// week view is created, for example in `application(_:didFinishLaunchingWithOptions:)`:
///
///     JZWeekViewColors.background = .systemGroupedBackground
///     JZWeekViewColors.today = JZWeekViewColors.dynamic(light: .systemBlue, dark: .systemTeal)
///
/// To support Dark Mode with a custom color, pass a dynamic color
/// (e.g. one created with `JZWeekViewColors.dynamic(light:dark:)` or from an asset catalog).
public enum JZWeekViewColors {

    /// Background of the collection view and of all header backgrounds (column, row, corner, all-day)
    public static var background: UIColor = {
        if #available(iOS 13.0, *) { return .systemBackground }
        return .white
    }()

    public static var columnHeaderWeekday: UIColor = dynamic(light: UIColor(hex: 0x757575), dark: UIColor(hex: 0xAEAEB2))
    public static var columnHeaderDay: UIColor = dynamic(light: UIColor(hex: 0x757575), dark: UIColor(hex: 0xAEAEB2))
    public static var allDayHeader: UIColor = dynamic(light: UIColor(hex: 0x757575), dark: UIColor(hex: 0xAEAEB2))
    public static var rowHeaderTime: UIColor = dynamic(light: UIColor(hex: 0x999999), dark: UIColor(hex: 0x8E8E93))
    public static var gridLine: UIColor = dynamic(light: .lightGray, dark: UIColor(hex: 0x38383A))

    /// Text color of the time label shown while long pressing/moving an event
    public static var longPressTime: UIColor = dynamic(light: .gray, dark: UIColor(hex: 0x98989D))

    public static var today: UIColor = dynamic(light: UIColor(hex: 0x0089FF), dark: UIColor(hex: 0x0A84FF))
    public static var appleCalendarRed: UIColor = dynamic(light: UIColor(hex: 0xFC3D39), dark: UIColor(hex: 0xFF453A))

    /// Creates a color that resolves to `light` or `dark` depending on the current interface style (iOS 13+).
    /// On earlier iOS versions `light` is returned.
    public static func dynamic(light: UIColor, dark: UIColor) -> UIColor {
        if #available(iOS 13.0, *) {
            return UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? dark : light
            }
        }
        return light
    }
}

extension UIColor {

    fileprivate convenience init(red: Int, green: Int, blue: Int, a: CGFloat = 1.0) {
        self.init(
            red: CGFloat(red) / 255.0,
            green: CGFloat(green) / 255.0,
            blue: CGFloat(blue) / 255.0,
            alpha: a
        )
    }
    // Get UIColor by hex
    fileprivate convenience init(hex: Int, a: CGFloat = 1.0) {
        self.init(
            red: (hex >> 16) & 0xFF,
            green: (hex >> 8) & 0xFF,
            blue: hex & 0xFF,
            a: a
        )
    }
}
