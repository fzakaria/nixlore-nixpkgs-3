From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.20.0 -> 1.21.0
Date: Fri, 03 Nov 2017 23:20:35 +0000
Message-ID: <31175.r74234745@nixpkgs.nixlore.dev>
In-Reply-To: <31175@nixpkgs.nixlore.dev>
References: <31175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31175#pullrequestreview-74234745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For system: x86_64-darwin

```
Building stage0 compiler artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
thread 'main' panicked at 'failed to execute command: "/nix/store/h8q71ig8b8i83xbza1fasq0p2ci030cq-rustc-bootstrap-1.20.0/bin/cargo" "build" "-j" "2" "--target" "x86_64-apple-darwin" "--release" "--frozen" "--features" " jemalloc llvm" "--manifest-path" "/private/tmp/nix-build-rustc-1.21.0.drv-0/rustc-1.21.0-src/src/rustc/Cargo.toml" "--message-format" "json"
error: No such file or directory (os error 2)', src/bootstrap/compile.rs:815:18
note: Run with `RUST_BACKTRACE=1` for a backtrace.
failed to run: /private/tmp/nix-build-rustc-1.21.0.drv-0/rustc-1.21.0-src/build/bootstrap/debug/bootstrap build
Build completed unsuccessfully in 1:32:26
make: *** [Makefile:24: all] Error 1
builder for '/nix/store/px4i6isbjgqnnaqyww125f4y165l8cwf-rustc-1.21.0.drv' failed with exit code 2
error: build of '/nix/store/px4i6isbjgqnnaqyww125f4y165l8cwf-rustc-1.21.0.drv' on 'ssh://mac1' failed: builder for '/nix/store/px4i6isbjgqnnaqyww125f4y165l8cwf-rustc-1.21.0.drv' failed with exit code 2
error: build of '/nix/store/px4i6isbjgqnnaqyww125f4y165l8cwf-rustc-1.21.0.drv' failed
```
