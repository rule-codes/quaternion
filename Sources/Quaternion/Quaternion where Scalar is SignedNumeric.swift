extension Quaternion where Scalar: SignedNumeric {

    @inlinable
    public static var identity: Self {
        Self(w: 1, x: 0, y: 0, z: 0)
    }

    @inlinable
    public func multiplied(by other: Self) -> Self {
        Self(
            w: w * other.w - x * other.x - y * other.y - z * other.z,
            x: w * other.x + x * other.w + y * other.z - z * other.y,
            y: w * other.y - x * other.z + y * other.w + z * other.x,
            z: w * other.z + x * other.y - y * other.x + z * other.w
        )
    }

    @inlinable
    public var conjugate: Self {
        Self(w: w, x: -x, y: -y, z: -z)
    }

    @inlinable
    public static prefix func - (quaternion: Self) -> Self {
        Self(w: -quaternion.w, x: -quaternion.x, y: -quaternion.y, z: -quaternion.z)
    }

    @inlinable
    public func dot(_ other: Self) -> Scalar {
        w * other.w + x * other.x + y * other.y + z * other.z
    }
}
