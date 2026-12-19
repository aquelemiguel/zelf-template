const std = @import("std");
const zelf = @import("zelf");

pub fn build(b: *std.Build) void {
    zelf.addSendStep(b, .{
        .name = "my-payload",
        .root = b.path("src/main.zig"),
    });
}
