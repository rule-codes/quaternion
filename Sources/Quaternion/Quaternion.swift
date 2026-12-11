@frozen public struct Quaternion<Scalar> {
    public var w: Scalar

    public var x: Scalar

    public var y: Scalar

    public var z: Scalar

    @inlinable
    public init(w: Scalar, x: Scalar, y: Scalar, z: Scalar) {
        self.w = w
        self.x = x
        self.y = y
        self.z = z
    }
}

extension Quaternion: Sendable where Scalar: Sendable {}

extension Quaternion: Equatable where Scalar: Equatable {}

extension Quaternion: Hashable where Scalar: Hashable {}
