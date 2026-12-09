const builtin = @import("builtin");
const std = @import("std");
const assert = std.debug.assert;
const expect = std.testing.expect;

comptime {
    assert(@freeze(undef(bool)) == false);
    assert(@freeze(undef(i32)) == 0);

    assert(@freeze(undef(@Vector(2, bool)))[1] == false);
    assert(@freeze(undef(@Vector(2, i32)))[1] == 0);
}

test "@freeze bool" {
    // Tests that we don't trip the "corrupt switch" safety check.
    switch (@freeze(undef(bool))) {
        false, true => {},
    }
}

test "@freeze bool vector" {
    if (builtin.zig_backend == .stage2_wasm) return error.SkipZigTest;

    var v: @Vector(4, bool) = .{ false, undefined, true, undefined };
    v = @freeze(v);
    try expect(@reduce(.Or, v));
    try expect(!v[0]);
    switch (v[1]) {
        false, true => {},
    }
    try expect(v[2]);
    switch (v[3]) {
        false, true => {},
    }
}

test "@freeze integer" {
    // Tests that we don't trip the "corrupt switch" safety check.
    switch (@freeze(undef(u2))) {
        0, 1, 2, 3 => {},
    }
}

test "@freeze integer vector" {
    if (builtin.zig_backend == .stage2_wasm) return error.SkipZigTest;

    var v: @Vector(4, i2) = .{ -2, undefined, 1, undefined };
    v = @freeze(v);
    try expect(v[0] == -2);
    switch (v[1]) {
        -2, -1, 0, 1 => {},
    }
    try expect(v[2] == 1);
    switch (v[3]) {
        -2, -1, 0, 1 => {},
    }
}

fn undef(comptime T: type) T {
    return undefined;
}
