From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.32.1 -> 0.35.0
Date: Sun, 25 Mar 2018 23:39:29 +0000
Message-ID: <37811.c376013149@nixpkgs.nixlore.dev>
In-Reply-To: <37811@nixpkgs.nixlore.dev>
References: <37811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37811#issuecomment-376013149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37811&attempt_id=2f86418d-7665-43b1-ac8f-bc00bfac4dfc)

Attempted: rust-bindgen

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p4x9njgq4fyngr739isqzc90f5ykra1g-rust-bindgen-0.35.0
shrinking /nix/store/p4x9njgq4fyngr739isqzc90f5ykra1g-rust-bindgen-0.35.0/bin/.bindgen-wrapped
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4x9njgq4fyngr739isqzc90f5ykra1g-rust-bindgen-0.35.0/bin
patching script interpreter paths in /nix/store/p4x9njgq4fyngr739isqzc90f5ykra1g-rust-bindgen-0.35.0
checking for references to /build in /nix/store/p4x9njgq4fyngr739isqzc90f5ykra1g-rust-bindgen-0.35.0...
/nix/store/p4x9njgq4fyngr739isqzc90f5ykra1g-rust-bindgen-0.35.0
```
