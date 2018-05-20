From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: fix build
Date: Sun, 20 May 2018 10:53:00 +0000
Message-ID: <40808.c390472555@nixpkgs.nixlore.dev>
In-Reply-To: <40808@nixpkgs.nixlore.dev>
References: <40808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40808#issuecomment-390472555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40808&attempt_id=6ac520e9-7fc9-4366-86ef-95fc2870297e)

Attempted: cargo-vendor

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ws1fjbz186vvi5rqif5c6q73m95nls4-rust_cargo-vendor-0.1.13
shrinking /nix/store/5ws1fjbz186vvi5rqif5c6q73m95nls4-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ws1fjbz186vvi5rqif5c6q73m95nls4-rust_cargo-vendor-0.1.13/lib  /nix/store/5ws1fjbz186vvi5rqif5c6q73m95nls4-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/5ws1fjbz186vvi5rqif5c6q73m95nls4-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/5ws1fjbz186vvi5rqif5c6q73m95nls4-rust_cargo-vendor-0.1.13...
/nix/store/5ws1fjbz186vvi5rqif5c6q73m95nls4-rust_cargo-vendor-0.1.13
```
