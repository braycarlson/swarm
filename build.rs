fn main() {
    println!("cargo::rerun-if-changed=assets/swarm-icon.ico");
    println!("cargo::rerun-if-changed=build.rs");
    println!("cargo::rustc-check-cfg=cfg(optimized)");
    println!("cargo::rerun-if-env-changed=OPT_LEVEL");

    let optimization_level =
        std::env::var("OPT_LEVEL").expect("cargo sets OPT_LEVEL for a build script");

    if optimization_level != "0" {
        println!("cargo::rustc-cfg=optimized");
    }

    let target_os = std::env::var("CARGO_CFG_TARGET_OS")
        .expect("cargo sets CARGO_CFG_TARGET_OS for a build script");

    if target_os != "windows" {
        return;
    }

    let mut resource = winresource::WindowsResource::new();

    resource.set_icon_with_id("assets/swarm-icon.ico", "1000").set("InternalName", "swarm");

    if let Err(error) = resource.compile() {
        println!("cargo::warning=the Windows resource was not embedded: {error}");
    }
}
