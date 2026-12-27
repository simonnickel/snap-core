//
//  SNAP - https://github.com/simonnickel/snap
//  Created by Simon Nickel
//

import SwiftUI

/// Extends `Angle` to be `Codable`.
///
/// SwiftUI has its own conformance from iOS 26 and macOS 26, which an app uses once these are its deployment target. Both have the same format, so stored data stays readable.
extension Angle: @retroactive Codable {
	
	public init(from decoder: Decoder) throws {
		self.init(radians: try decoder.singleValueContainer().decode(Double.self))
	}
	
	public func encode(to encoder: Encoder) throws {
		var container = encoder.singleValueContainer()
		try container.encode(radians)
	}
	
}
