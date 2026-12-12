#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Quaternion
    import Testing

    extension Allocations {
        @Test
        func `Quaternion counted by hand`() {
            let start = Quaternion<Double>(w: 0.8, x: 0.6, y: 0, z: 0)
            let end = Quaternion<Double>(w: 0.6, x: 0, y: 0.8, z: 0)
            Self.record("Quaternion.angle", expected: 0) {
                Benchmark.consume(start.angle)
            }
            Self.record("Quaternion.interpolated(to:at:)", expected: 0) {
                Benchmark.consume(start.interpolated(to: end, at: 0.5))
            }
        }
    }
#endif
