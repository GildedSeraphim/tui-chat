const std = @import("std");

pub fn build(b: *std.Build) void {
    //   const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    //const translate_c = b.addTranslateC(.{
    //    .root_source_file = b.path("src/c.h"),
    //    .target = target,
    //    .optimize = optimize,
    //    .link_libc = true,
    //});

    const exe = b.addExecutable(.{
        .name = "TUI Chat",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = b.graph.host,
            .optimize = optimize,
        }),
    });
    b.default_step.dependOn(&exe.step);

    // ### Libraries ###
    exe.linkSystemLibrary("ssl");
    exe.linkSystemLibrary("crypto");
    exe.linkSystemLibrary("opus");
    exe.linkSystemLibrary("portaudio");
    // #################

    exe.linkLibCpp();
    //exe.root_module.addImport("c", translate_c.createModule());
    b.installArtifact(exe);

    const run_exe = b.addRunArtifact(exe);
    const run_step = b.step("run", "Run the application");
    run_step.dependOn(&run_exe.step);
}
