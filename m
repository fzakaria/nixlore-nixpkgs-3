From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vendor: fix build
Date: Sun, 20 May 2018 10:36:11 +0000
Message-ID: <40808.c390471798@nixpkgs.nixlore.dev>
In-Reply-To: <40808@nixpkgs.nixlore.dev>
References: <40808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40808#issuecomment-390471798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40808&attempt_id=c347b0b6-4a01-4f5c-a932-fcaea2964530)

Attempted: cargo-vendor

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/alb7j9m3cpmfkr6dp45s24l5bcipq43x-rust_cargo-vendor-0.1.13
shrinking /nix/store/alb7j9m3cpmfkr6dp45s24l5bcipq43x-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/alb7j9m3cpmfkr6dp45s24l5bcipq43x-rust_cargo-vendor-0.1.13/lib  /nix/store/alb7j9m3cpmfkr6dp45s24l5bcipq43x-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/alb7j9m3cpmfkr6dp45s24l5bcipq43x-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/alb7j9m3cpmfkr6dp45s24l5bcipq43x-rust_cargo-vendor-0.1.13...
/nix/store/alb7j9m3cpmfkr6dp45s24l5bcipq43x-rust_cargo-vendor-0.1.13
```
