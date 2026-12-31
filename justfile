set shell := ["sh", "-c"]
set windows-shell := ["powershell.exe", "-c"]

[doc('Build the release binary for a target triple: just build [target]')]
build target="":
    cargo xtask build {{ target }}

[doc('Compile every crate and target without running it')]
check:
    cargo check --workspace --all-targets

[doc('Run the continuous integration pipeline')]
ci:
    cargo +nightly fmt --all --check
    cargo clippy --workspace --all-targets -- -D warnings
    cargo test --workspace
    cargo test --workspace --release

[doc('Build the release binaries for the host and for Windows')]
dist:
    cargo xtask dist

[doc('Format every crate')]
fmt:
    cargo +nightly fmt --all

[doc('Build and install the release binary: just install [dir]')]
install dir="":
    cargo xtask install {{ dir }}

[doc('Lint the binary, the benchmarks, and xtask with tigerstyle-lsp and clippy, and check the format')]
lint:
    tigerstyle-lsp check src benches xtask --format concise
    cargo clippy --workspace --all-targets
    cargo +nightly fmt --all --check

[default]
[doc('List every recipe')]
list:
    @just --list

[doc('Run every test suite')]
test:
    cargo test --workspace
