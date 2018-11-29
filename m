From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Thu, 29 Nov 2018 18:18:49 +0000
Message-ID: <51136.c442938442@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442938442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=cbc2de47-cf88-4b39-82ba-8c30c5ccede3)

Attempted: rustup

Partial log (click to expand)
```
/nix/store/wwbplb94h9gqc0lwq08whalnps2yg3jj-rustup-1.15.0/bin /build/source
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wwbplb94h9gqc0lwq08whalnps2yg3jj-rustup-1.15.0
shrinking /nix/store/wwbplb94h9gqc0lwq08whalnps2yg3jj-rustup-1.15.0/bin/rustup
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwbplb94h9gqc0lwq08whalnps2yg3jj-rustup-1.15.0/bin
patching script interpreter paths in /nix/store/wwbplb94h9gqc0lwq08whalnps2yg3jj-rustup-1.15.0
checking for references to /build in /nix/store/wwbplb94h9gqc0lwq08whalnps2yg3jj-rustup-1.15.0...
/nix/store/wwbplb94h9gqc0lwq08whalnps2yg3jj-rustup-1.15.0
```
