From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.13.0 -> 1.15.0
Date: Thu, 29 Nov 2018 17:05:52 +0000
Message-ID: <51136.c442913751@nixpkgs.nixlore.dev>
In-Reply-To: <51136@nixpkgs.nixlore.dev>
References: <51136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51136#issuecomment-442913751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51136&attempt_id=79005cdb-d013-4cad-ad1d-25da9b003b17)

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
