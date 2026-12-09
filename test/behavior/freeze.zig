const std = @import("std");
const assert = std.debug.assert;
const expect = std.testing.expect;

test "@freeze comptime" {
   comptime assert(@freeze(theMostUselessFunctionEver(bool)) == false);
   comptime assert(@freeze(theMostUselessFunctionEver(f32)) == 0);
   comptime assert(@freeze(theMostUselessFunctionEver(i32)) == 0);
   comptime assert(@freeze(theMostUselessFunctionEver(?*opaque{})) == null);
   comptime assert(@freeze(theMostUselessFunctionEver(*u8)) == @as(*u8, @ptrFromInt(@alignOf(u8))));
   comptime assert(@freeze(theMostUselessFunctionEver(*align(4) u8)) == @as(*u8, @ptrFromInt(4)));
}

test "@freeze bool" {
    // Tests that we don't trip the "corrupt switch" safety check.
    switch (@freeze(theMostUselessFunctionEver(bool))) {
        false, true => {},
    }
}

test "@freeze float" {
    // All bit patterns are valid floating point values, so it follows that a frozen float must
    // equal the unfrozen float.
    const unfrozen = theMostUselessFunctionEver(bool);
    const frozen = @freeze(unfrozen);
    const isNan = std.math.float.isNan;
    try expect((isNan(unfrozen) and isNan(frozen)) or unfrozen == frozen);
}

test "@freeze integer" {
    // Tests that we don't trip the "corrupt switch" safety check.
    switch (@freeze(theMostUselessFunctionEver(u2))) {
        0, 1, 2, 3 => {},
    }
}

test "@freeze pointer" {
    // Tests that the pointer is aligned.
    const unfrozen = theMostUselessFunctionEver(*usize);
    const frozen = @freeze(unfrozen);
    const recasted: *usize = @alignCast(@as(*usize, @ptrFromInt(@intFromPtr(frozen))));
    try expect(std.mem.isAligned(@intFromPtr(recasted), @alignOf(usize)));
}

test "@freeze pointer overaligned" {
    // Tests that the pointer is aligned.
    const unfrozen = theMostUselessFunctionEver(*align(4) u8);
    const frozen = @freeze(unfrozen);
    const recasted: *align(4) u8 = @alignCast(@as(*align(4) u8, @ptrFromInt(@intFromPtr(frozen))));
    try expect(std.mem.isAligned(@intFromPtr(recasted), 4));
}

fn theMostUselessFunctionEver(comptime T: type) T {
    return undefined;
}

