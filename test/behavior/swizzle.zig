const builtin = @import("builtin");
const std = @import("std");
const expect = std.testing.expect;

test "swizzle u8" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleU8();
    try swizzleU8();
}

fn swizzleU8() !void {
    var vector: @Vector(16, u8) = .{
        0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7,
        0xa8, 0xa9, 0xaa, 0xab, 0xac, 0xad, 0xae, 0xaf,
    };
    var indexes: @Vector(16, u8) = .{ 15, 0, 7, 7, 8, 1, 14, 2, 13, 3, 12, 4, 11, 5, 10, 6 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(16, u8));
    try expect(result[0] == 0xaf);
    try expect(result[1] == 0xa0);
    try expect(result[2] == 0xa7);
    try expect(result[3] == 0xa7);
    try expect(result[4] == 0xa8);
    try expect(result[5] == 0xa1);
    try expect(result[6] == 0xae);
    try expect(result[7] == 0xa2);
    try expect(result[8] == 0xad);
    try expect(result[9] == 0xa3);
    try expect(result[10] == 0xac);
    try expect(result[11] == 0xa4);
    try expect(result[12] == 0xab);
    try expect(result[13] == 0xa5);
    try expect(result[14] == 0xaa);
    try expect(result[15] == 0xa6);
}

test "swizzle i32" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleI32();
    try swizzleI32();
}

fn swizzleI32() !void {
    var vector: @Vector(4, i32) = .{ -2147483648, -1, 0, 2147483647 };
    var indexes: @Vector(4, u32) = .{ 3, 0, 0, 1 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(4, i32));
    try expect(result[0] == 2147483647);
    try expect(result[1] == -2147483648);
    try expect(result[2] == -2147483648);
    try expect(result[3] == -1);
}

test "swizzle u64" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleU64();
    try swizzleU64();
}

fn swizzleU64() !void {
    var vector: @Vector(4, u64) = .{ 0, 1, 0x8000000000000000, 0xffffffffffffffff };
    var indexes: @Vector(4, u8) = .{ 2, 3, 1, 2 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(4, u64));
    try expect(result[0] == 0x8000000000000000);
    try expect(result[1] == 0xffffffffffffffff);
    try expect(result[2] == 1);
    try expect(result[3] == 0x8000000000000000);
}

test "swizzle f32" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleF32();
    try swizzleF32();
}

fn swizzleF32() !void {
    var vector: @Vector(4, f32) = .{ @bitCast(@as(u32, 0x7fc12345)), -0.0, 1.5, 0.0 };
    var indexes: @Vector(4, u8) = .{ 1, 0, 0, 2 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(4, f32));
    try expect(@as(u32, @bitCast(result[0])) == 0x80000000);
    try expect(@as(u32, @bitCast(result[1])) == 0x7fc12345);
    try expect(@as(u32, @bitCast(result[2])) == 0x7fc12345);
    try expect(@as(u32, @bitCast(result[3])) == 0x3fc00000);
}

test "swizzle f80" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleF80();
    try swizzleF80();
}

fn swizzleF80() !void {
    var vector: @Vector(3, f80) = .{ 1.5, -2.5, 3.5 };
    var indexes: @Vector(4, u8) = .{ 2, 0, 0, 1 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(4, f80));
    try expect(result[0] == 3.5);
    try expect(result[1] == 1.5);
    try expect(result[2] == 1.5);
    try expect(result[3] == -2.5);
}

test "swizzle bool" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleBool();
    try swizzleBool();
}

fn swizzleBool() !void {
    var vector: @Vector(4, bool) = .{ true, false, false, true };
    var indexes: @Vector(4, u8) = .{ 1, 3, 0, 2 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(4, bool));
    try expect(result[0] == false);
    try expect(result[1] == true);
    try expect(result[2] == true);
    try expect(result[3] == false);
}

test "swizzle pointer" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzlePointer();
    try swizzlePointer();
}

fn swizzlePointer() !void {
    var pointees: [3]u8 = undefined;
    var vector: @Vector(3, *u8) = .{ &pointees[0], &pointees[1], &pointees[2] };
    var indexes: @Vector(3, u8) = .{ 2, 0, 2 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(3, *u8));
    try expect(result[0] == &pointees[2]);
    try expect(result[1] == &pointees[0]);
    try expect(result[2] == &pointees[2]);
}

test "swizzle optional pointer" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleOptionalPointer();
    try swizzleOptionalPointer();
}

fn swizzleOptionalPointer() !void {
    var pointees: [2]u8 = undefined;
    var vector: @Vector(3, ?*u8) = .{ &pointees[0], null, &pointees[1] };
    var indexes: @Vector(3, u8) = .{ 1, 2, 1 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(3, ?*u8));
    try expect(result[0] == null);
    try expect(result[1] == &pointees[1]);
    try expect(result[2] == null);
}

test "swizzle u0" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;

    try comptime swizzleU0();
    try swizzleU0();
}

fn swizzleU0() !void {
    var vector: @Vector(3, u0) = .{ 0, 0, 0 };
    var indexes: @Vector(2, u8) = .{ 2, 0 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(2, u0));
    try expect(result[0] == 0);
    try expect(result[1] == 0);
}

test "swizzle with more indexes than elements" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleMoreIndexesThanElements();
    try swizzleMoreIndexesThanElements();
}

fn swizzleMoreIndexesThanElements() !void {
    var vector: @Vector(3, u8) = .{ 0xa0, 0xa1, 0xa2 };
    var indexes: @Vector(7, u8) = .{ 2, 2, 0, 1, 0, 1, 2 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(7, u8));
    try expect(result[0] == 0xa2);
    try expect(result[1] == 0xa2);
    try expect(result[2] == 0xa0);
    try expect(result[3] == 0xa1);
    try expect(result[4] == 0xa0);
    try expect(result[5] == 0xa1);
    try expect(result[6] == 0xa2);
}

test "swizzle bool with 16 indexes into 4 elements" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleBool16IndexesInto4Elements();
    try swizzleBool16IndexesInto4Elements();
}

fn swizzleBool16IndexesInto4Elements() !void {
    var vector: @Vector(4, bool) = .{ true, false, false, true };
    var indexes: @Vector(16, u8) = .{ 3, 0, 2, 1, 1, 3, 0, 2, 2, 1, 3, 0, 0, 2, 1, 3 };
    const vector_ptr: *volatile @Vector(4, bool) = &vector;
    const indexes_ptr: *volatile @Vector(16, u8) = &indexes;
    const result = vector_ptr.*.[indexes_ptr.*];
    const expected: @Vector(16, bool) = .{
        true,  true,  false, false, false, true,  true,  false,
        false, false, true,  true,  true,  false, false, true,
    };
    try expect(@reduce(.And, result == expected));
}

test "swizzle with one index" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleOneIndex();
    try swizzleOneIndex();
}

fn swizzleOneIndex() !void {
    var vector: @Vector(3, u8) = .{ 0xa0, 0xa1, 0xa2 };
    var indexes: @Vector(1, u8) = .{2};
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(1, u8));
    try expect(result[0] == 0xa2);
}

test "swizzle with no indexes" {
    try comptime swizzleNoIndexes();
    try swizzleNoIndexes();
}

fn swizzleNoIndexes() !void {
    var vector: @Vector(3, u8) = .{ 0xa0, 0xa1, 0xa2 };
    const indexes: @Vector(0, u8) = .{};
    _ = &vector;
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(0, u8));

    const empty_vector: @Vector(0, u8) = .{};
    const empty_result = empty_vector.[indexes];
    try expect(@TypeOf(empty_result) == @Vector(0, u8));
}

test "swizzle with u2 indexes" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleU2Indexes();
    try swizzleU2Indexes();
}

fn swizzleU2Indexes() !void {
    var vector: @Vector(4, u8) = .{ 0xa0, 0xa1, 0xa2, 0xa3 };
    var indexes: @Vector(4, u2) = .{ 3, 2, 0, 3 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(result[0] == 0xa3);
    try expect(result[1] == 0xa2);
    try expect(result[2] == 0xa0);
    try expect(result[3] == 0xa3);
}

test "swizzle with 8 u5 indexes into 16 elements" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzle8U5IndexesInto16Elements();
    try swizzle8U5IndexesInto16Elements();
}

fn swizzle8U5IndexesInto16Elements() !void {
    var vector: @Vector(16, u8) = .{
        0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7,
        0xa8, 0xa9, 0xaa, 0xab, 0xac, 0xad, 0xae, 0xaf,
    };
    var indexes: @Vector(8, u5) = .{ 15, 0, 7, 8, 1, 14, 9, 7 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    const expected: @Vector(8, u8) = .{ 0xaf, 0xa0, 0xa7, 0xa8, 0xa1, 0xae, 0xa9, 0xa7 };
    try expect(@reduce(.And, result == expected));
}

test "swizzle with usize indexes" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleUsizeIndexes();
    try swizzleUsizeIndexes();
}

fn swizzleUsizeIndexes() !void {
    var vector: @Vector(4, u8) = .{ 0xa0, 0xa1, 0xa2, 0xa3 };
    var indexes: @Vector(4, usize) = .{ 3, 2, 0, 3 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(result[0] == 0xa3);
    try expect(result[1] == 0xa2);
    try expect(result[2] == 0xa0);
    try expect(result[3] == 0xa3);
}

test "swizzle with u8 indexes into more than 256 elements" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleU8IndexesIntoMoreThan256Elements();
    try swizzleU8IndexesIntoMoreThan256Elements();
}

fn swizzleU8IndexesIntoMoreThan256Elements() !void {
    var array: [300]u8 = undefined;
    for (&array, 0..) |*elem, index| elem.* = @truncate(index *% 3);
    var vector: @Vector(300, u8) = array;
    var indexes: @Vector(4, u8) = .{ 255, 128, 127, 0 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(result[0] == 253);
    try expect(result[1] == 128);
    try expect(result[2] == 125);
    try expect(result[3] == 0);
}

test "swizzle with u16 indexes into more than 256 elements" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleU16IndexesIntoMoreThan256Elements();
    try swizzleU16IndexesIntoMoreThan256Elements();
}

fn swizzleU16IndexesIntoMoreThan256Elements() !void {
    var array: [300]u8 = undefined;
    for (&array, 0..) |*elem, index| elem.* = @intCast(index / 2);
    var vector: @Vector(300, u8) = array;
    var indexes: @Vector(4, u16) = .{ 299, 256, 255, 0 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(result[0] == 149);
    try expect(result[1] == 128);
    try expect(result[2] == 127);
    try expect(result[3] == 0);
}

test "swizzle concatenated vectors" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleConcatenatedVectors();
    try swizzleConcatenatedVectors();
}

fn swizzleConcatenatedVectors() !void {
    var a: @Vector(2, u8) = .{ 0xa0, 0xa1 };
    var b: @Vector(2, u8) = .{ 0xb0, 0xb1 };
    var indexes: @Vector(4, u8) = .{ 3, 0, 2, 1 };
    _ = .{ &a, &b, &indexes };
    const result = (a ++ b).[indexes];
    try expect(result[0] == 0xb1);
    try expect(result[1] == 0xa0);
    try expect(result[2] == 0xb0);
    try expect(result[3] == 0xa1);
}

test "swizzle u16 truncated to u8" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleU16TruncatedToU8();
    try swizzleU16TruncatedToU8();
}

fn swizzleU16TruncatedToU8() !void {
    var vector: @Vector(8, u16) = .{ 0xb0a0, 0xb1a1, 0xb2a2, 0xb3a3, 0xb4a4, 0xb5a5, 0xb6a6, 0xb7a7 };
    var indexes: @Vector(8, u8) = .{ 7, 0, 3, 3, 4, 1, 6, 2 };
    const vector_ptr: *volatile @Vector(8, u16) = &vector;
    const indexes_ptr: *volatile @Vector(8, u8) = &indexes;
    const result: @Vector(8, u8) = @truncate(vector_ptr.*.[indexes_ptr.*]);
    const expected: @Vector(8, u8) = .{ 0xa7, 0xa0, 0xa3, 0xa3, 0xa4, 0xa1, 0xa6, 0xa2 };
    try expect(@reduce(.And, result == expected));
}

test "swizzle with array of indexes" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleArrayOfIndexes();
    try swizzleArrayOfIndexes();
}

fn swizzleArrayOfIndexes() !void {
    var vector: @Vector(4, u8) = .{ 0xa0, 0xa1, 0xa2, 0xa3 };
    var indexes: [3]u8 = .{ 3, 0, 2 };
    _ = .{ &vector, &indexes };
    const result = vector.[indexes];
    try expect(@TypeOf(result) == @Vector(3, u8));
    try expect(result[0] == 0xa3);
    try expect(result[1] == 0xa0);
    try expect(result[2] == 0xa2);
}

test "swizzle with tuple of indexes" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleTupleOfIndexes();
    try swizzleTupleOfIndexes();
}

fn swizzleTupleOfIndexes() !void {
    var vector: @Vector(4, u8) = .{ 0xa0, 0xa1, 0xa2, 0xa3 };
    var a: u8 = 3;
    var b: u16 = 2;
    var c: i32 = 1;
    _ = .{ &vector, &a, &b, &c };
    const result = vector.[.{ a, @as(i32, 0), b, @intCast(c) }];
    try expect(@TypeOf(result) == @Vector(4, u8));
    try expect(result[0] == 0xa3);
    try expect(result[1] == 0xa0);
    try expect(result[2] == 0xa2);
    try expect(result[3] == 0xa1);

    const branch = vector.[if (a == 3) .{ @intCast(c), 0 } else .{ 0, 1 }];
    try expect(branch[0] == 0xa1);
    try expect(branch[1] == 0xa0);
}

test "swizzle comptime-known vector" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;
    if (builtin.cpu.arch.isSpirv()) return error.SkipZigTest;

    try comptime swizzleComptimeKnownVector();
    try swizzleComptimeKnownVector();
}

fn swizzleComptimeKnownVector() !void {
    const vector: @Vector(4, u8) = .{ 0xa0, 0xa1, 0xa2, 0xa3 };
    var indexes: @Vector(4, u8) = .{ 3, 2, 0, 3 };
    _ = &indexes;
    const result = vector.[indexes];
    try expect(result[0] == 0xa3);
    try expect(result[1] == 0xa2);
    try expect(result[2] == 0xa0);
    try expect(result[3] == 0xa3);
}

test "swizzle with comptime-known indexes" {
    if (builtin.zig_backend == .stage2_aarch64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_riscv64) return error.SkipZigTest;
    if (builtin.zig_backend == .stage2_sparc64) return error.SkipZigTest;

    try comptime swizzleComptimeKnownIndexes();
    try swizzleComptimeKnownIndexes();
}

fn swizzleComptimeKnownIndexes() !void {
    var vector: @Vector(4, u8) = .{ 0xa0, 0xa1, 0xa2, 0xa3 };
    _ = &vector;
    const indexes: @Vector(4, i32) = .{ 3, 2, 0, 3 };
    const result = vector.[indexes];
    try expect(result[0] == 0xa3);
    try expect(result[1] == 0xa2);
    try expect(result[2] == 0xa0);
    try expect(result[3] == 0xa3);

    const inline_result = vector.[.{ 1, 0 }];
    try expect(inline_result[0] == 0xa1);
    try expect(inline_result[1] == 0xa0);
}
