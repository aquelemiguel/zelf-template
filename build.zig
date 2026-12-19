const std = @import("std");
const zelf_build = @import("zelf");

pub fn build(b: *std.Build) void {
    const zelf_dep = b.dependencyFromBuildZig(zelf_build, .{});

    const elf = zelf_build.addPayload(b, zelf_dep.builder, .{
        .name = "my-payload",
        .root = b.path("src/main.zig"),
        .sdk = zelf_build.sdkOption(b),
    });

    const send_step = b.step("send", "Build and send the payload");
    send_step.dependOn(&zelf_build.addSend(b, elf, zelf_build.targetOptions(b)).step);
}
