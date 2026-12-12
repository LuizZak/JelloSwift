//
//  Utils.swift
//  JelloSwift
//
//  Created by Luiz Fernando Silva on 03/08/14.
//  Copyright (c) 2014 Luiz Fernando Silva. All rights reserved.
//

/// Clamps a value so it's always `>= minimum` and `<= maximum`
public func clamp<T: Comparable>(_ value: T, minimum: T, maximum: T) -> T {
    return value < minimum ? minimum
        : value > maximum ? maximum : value
}

extension Comparable {
    /// Clamps a value so it's always `>= minimum` and `<= maximum`
    func clamped(minimum: Self, maximum: Self) -> Self {
        return clamp(self, minimum: minimum, maximum: maximum)
    }
}

extension RangeReplaceableCollection where Iterator.Element: Equatable {
    /// Removes a given element from this collection, using the element's
    /// equality check to determine the first match to remove
    mutating func remove(_ object: Iterator.Element) {
        guard !isEmpty else { return }

        if let index = firstIndex(of: object) {
            remove(at: index)
        }
    }
}

extension RangeReplaceableCollection {
    /// Removes the first element that fulfills a given condition closure
    mutating func remove(where compute: (Iterator.Element) throws -> Bool) rethrows {
        guard !isEmpty else { return }

        if let index = try firstIndex(where: compute) {
            remove(at: index)
        }
    }
}
