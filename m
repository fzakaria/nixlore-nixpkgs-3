From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Thu, 29 Nov 2018 17:58:30 +0000
Message-ID: <51136.c442931862@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442931862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=4f21a4db-5167-4af7-8385-114f5122bae1)

Attempted: rustup

Partial log (click to expand)
```
/build/rustc-1.30.0-src/src
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xginfxq295ss0k9w4dd6fx920rrhjc0w-cargo-1.30.0
shrinking /nix/store/xginfxq295ss0k9w4dd6fx920rrhjc0w-cargo-1.30.0/bin/.cargo-wrapped
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xginfxq295ss0k9w4dd6fx920rrhjc0w-cargo-1.30.0/bin
patching script interpreter paths in /nix/store/xginfxq295ss0k9w4dd6fx920rrhjc0w-cargo-1.30.0
checking for references to /build in /nix/store/xginfxq295ss0k9w4dd6fx920rrhjc0w-cargo-1.30.0...
/nix/store/9nkgqrr54b4cyk9qa5dijv4x6kb5vkn0-rustup-1.15.0
```
