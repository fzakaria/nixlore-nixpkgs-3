From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Fri, 07 Sep 2018 07:06:49 +0000
Message-ID: <46210.c419344323@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-419344323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46210&attempt_id=7dba2a11-882b-4918-b59a-2e6f863bb087)

Attempted: way-cooler, cargo-update, cargo-download, cargo-vendor, cargo-edit, carnix

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9xz6yxp42jx0vrxnnv4dazrsbfw4a7p3-rust_cargo-vendor-0.1.13
shrinking /nix/store/9xz6yxp42jx0vrxnnv4dazrsbfw4a7p3-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9xz6yxp42jx0vrxnnv4dazrsbfw4a7p3-rust_cargo-vendor-0.1.13/lib  /nix/store/9xz6yxp42jx0vrxnnv4dazrsbfw4a7p3-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/9xz6yxp42jx0vrxnnv4dazrsbfw4a7p3-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/9xz6yxp42jx0vrxnnv4dazrsbfw4a7p3-rust_cargo-vendor-0.1.13...
error: build of '/nix/store/8fnc7yd74x5pjll7zshsarz0hb0g0rs1-way-cooler-with-extensions-0.8.0.drv' failed
```
