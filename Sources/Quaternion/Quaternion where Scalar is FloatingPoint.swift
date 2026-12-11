extension Quaternion where Scalar: FloatingPoint {

    @inlinable
    public var norm: Scalar {
        dot(self).squareRoot()
    }

    @inlinable
    public var normalized: Self {
        let length = norm
        return Self(w: w / length, x: x / length, y: y / length, z: z / length)
    }

    @inlinable
    public var inverse: Self {
        let square = dot(self)
        return Self(w: w / square, x: -x / square, y: -y / square, z: -z / square)
    }
}
