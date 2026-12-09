const std = @import("std");
const assert = std.debug.assert;
const expect = std.testing.expect;

comptime {
    assert(@freeze(undef(bool)) == false);
    assert(@freeze(undef(f32)) == 0);
    assert(@freeze(undef(i32)) == 0);
    assert(@freeze(undef(?*opaque {})) == null);
    assert(@freeze(undef(*u8)) == @as(*u8, @ptrFromInt(@alignOf(u8))));
    assert(@freeze(undef(*align(4) u8)) == @as(*u8, @ptrFromInt(4)));

    assert(@freeze(undef(@Vector(2, bool)))[1] == false);
    assert(@freeze(undef(@Vector(2, f32)))[1] == 0);
    assert(@freeze(undef(@Vector(2, i32)))[1] == 0);
    assert(@freeze(undef(@Vector(2, ?*opaque {})))[1] == null);
    assert(@freeze(undef(@Vector(2, *u8)))[1] == @as(*u8, @ptrFromInt(@alignOf(u8))));
    assert(@freeze(undef(@Vector(2, *align(4) u8)))[1] == @as(*u8, @ptrFromInt(4)));
}

test "@freeze bool" {
    // Tests that we don't trip the "corrupt switch" safety check.
    switch (@freeze(undef(bool))) {
        false, true => {},
    }
}

test "@freeze bool vector" {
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

test "@freeze float" {
    // Branches on the result of freeze, demonstrating the value is no longer undefined.
    if (@freeze(undef(f32)) != 0.0) {} else {}
}

test "@freeze float vector" {
    var v: @Vector(4, f32) = .{ 0.0, undefined, -3.14, undefined };
    v = @freeze(v);
    try expect(v[0] == 0.0);
    if (v[1] != 0.0) {} else {}
    try expect(v[2] == -3.14);
    if (v[3] != 0.0) {} else {}
}

test "@freeze integer" {
    // Tests that we don't trip the "corrupt switch" safety check.
    switch (@freeze(undef(u2))) {
        0, 1, 2, 3 => {},
    }
}

test "@freeze integer vector" {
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

test "@freeze pointer" {
    // Tests that the pointer is aligned.
    const unfrozen = undef(*usize);
    const frozen = @freeze(unfrozen);
    const recasted: *usize = @alignCast(@as(*usize, @ptrFromInt(@intFromPtr(frozen))));
    try expect(std.mem.isAligned(@intFromPtr(recasted), @alignOf(usize)));
}

test "@freeze pointer overaligned" {
    // Tests that the pointer is aligned.
    const unfrozen = undef(*align(4) u8);
    const frozen = @freeze(unfrozen);
    const recasted: *align(4) u8 = @alignCast(@as(*align(4) u8, @ptrFromInt(@intFromPtr(frozen))));
    try expect(std.mem.isAligned(@intFromPtr(recasted), 4));
}

fn undef(comptime T: type) T {
    return undefined;
}
