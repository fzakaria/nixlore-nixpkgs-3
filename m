From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Tue, 27 Nov 2018 19:54:43 +0000
Message-ID: <51136.c442194665@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442194665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=e6ba982d-1ae7-47b0-8de6-bcf9780ea92f)

Attempted: rustup

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mf4xry07prswzlibaf9lw7kfgvr5s8qi-cargo-vendor-normalise
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mf4xry07prswzlibaf9lw7kfgvr5s8qi-cargo-vendor-normalise/bin
patching script interpreter paths in /nix/store/mf4xry07prswzlibaf9lw7kfgvr5s8qi-cargo-vendor-normalise
checking for references to /build in /nix/store/mf4xry07prswzlibaf9lw7kfgvr5s8qi-cargo-vendor-normalise...
wrapping `/nix/store/mf4xry07prswzlibaf9lw7kfgvr5s8qi-cargo-vendor-normalise/bin/cargo-vendor-normalise'...
running install tests
cannot build derivation '/nix/store/afz66qq4zlk8qbf6z1gc7p96y7lrk1g2-rustup-1.15.0-vendor.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/78h942zcgmzw1vj9cgbylnl5rfm0j6jq-rustup-1.15.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/78h942zcgmzw1vj9cgbylnl5rfm0j6jq-rustup-1.15.0.drv' failed
```
