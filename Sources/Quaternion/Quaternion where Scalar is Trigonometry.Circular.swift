extension Quaternion where Scalar: Trigonometry.Circular {

    @inlinable
    public var angle: Scalar {
        let sine = (x * x + y * y + z * z).squareRoot()
        return 2 * Scalar.atan2(sine, abs(w))
    }

    @inlinable
    public func interpolated(to other: Self, at share: Scalar) -> Self {
        var relative = conjugate.multiplied(by: other)
        if relative.w < 0 { relative = -relative }
        let sine = (relative.x * relative.x + relative.y * relative.y + relative.z * relative.z).squareRoot()
        guard sine > 0, sine.isFinite else { return self }
        let half = Scalar.atan2(sine, relative.w) * share
        let scale = Scalar.sin(half) / sine
        return multiplied(
            by: Self(w: Scalar.cos(half), x: relative.x * scale, y: relative.y * scale, z: relative.z * scale)
        )
    }
}
