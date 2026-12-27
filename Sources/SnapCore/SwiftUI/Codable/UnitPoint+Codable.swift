//
//  SNAP - https://github.com/simonnickel/snap
//  Created by Simon Nickel
//

import SwiftUI

/// Extends `UnitPoint` to be `Codable`.
///
/// SwiftUI has its own conformance from iOS 26 and macOS 26, which an app uses once these are its deployment target. Both have the same format, so stored data stays readable.
extension UnitPoint: @retroactive Codable {
	
	public init(from decoder: Decoder) throws {
		var container = try decoder.unkeyedContainer()
		self.init(
			x: try container.decode(CGFloat.self),
			y: try container.decode(CGFloat.self),
		)
	}
	
	public func encode(to encoder: Encoder) throws {
		var container = encoder.unkeyedContainer()
		try container.encode(x)
		try container.encode(y)
	}
	
}
