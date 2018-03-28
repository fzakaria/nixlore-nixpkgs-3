From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: fix equality testing
Date: Wed, 28 Mar 2018 08:41:02 +0000
Message-ID: <37928.c376808225@nixpkgs.nixlore.dev>
In-Reply-To: <37928@nixpkgs.nixlore.dev>
References: <37928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37928#issuecomment-376808225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37928&attempt_id=5c000763-f752-4cd2-b0e2-d5573a008421)

Attempted: cargo-vendor

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/70ppwdhbny6991arfr16ydj439iikhy0-rust_cargo-vendor-0.1.13
shrinking /nix/store/70ppwdhbny6991arfr16ydj439iikhy0-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/70ppwdhbny6991arfr16ydj439iikhy0-rust_cargo-vendor-0.1.13/lib  /nix/store/70ppwdhbny6991arfr16ydj439iikhy0-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/70ppwdhbny6991arfr16ydj439iikhy0-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/70ppwdhbny6991arfr16ydj439iikhy0-rust_cargo-vendor-0.1.13...
/nix/store/70ppwdhbny6991arfr16ydj439iikhy0-rust_cargo-vendor-0.1.13
```
