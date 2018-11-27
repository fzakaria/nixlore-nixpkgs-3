From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Carnix: 0.8 -> 0.9
Date: Tue, 27 Nov 2018 16:54:30 +0000
Message-ID: <50923.c442133658@nixpkgs.nixlore.dev>
In-Reply-To: <50923@nixpkgs.nixlore.dev>
References: <50923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50923#issuecomment-442133658
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50923&attempt_id=7bbf5252-8bf8-42e5-9631-1e6b1770e3d7)

Attempted: carnix, cargo-vendor

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ai26m6j8zhvl99x734kccsplcf927lfn-rust_cargo-vendor-0.1.13
shrinking /nix/store/ai26m6j8zhvl99x734kccsplcf927lfn-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ai26m6j8zhvl99x734kccsplcf927lfn-rust_cargo-vendor-0.1.13/lib  /nix/store/ai26m6j8zhvl99x734kccsplcf927lfn-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/ai26m6j8zhvl99x734kccsplcf927lfn-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/ai26m6j8zhvl99x734kccsplcf927lfn-rust_cargo-vendor-0.1.13...
/nix/store/bhy3c4csc9nssb3yvm5q910lhrg6711a-rust_carnix-0.9.1
/nix/store/ai26m6j8zhvl99x734kccsplcf927lfn-rust_cargo-vendor-0.1.13
```
