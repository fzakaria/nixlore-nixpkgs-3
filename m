From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: init at 0.6.0
Date: Tue, 10 Jul 2018 10:46:09 +0000
Message-ID: <43278.c403780722@nixpkgs.nixlore.dev>
In-Reply-To: <43278@nixpkgs.nixlore.dev>
References: <43278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43278#issuecomment-403780722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43278&attempt_id=f1ee6d36-1d6e-4561-b8a0-bc03ab267595)

Attempted: kail

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/k30x0q0pjz7gdxkibh3lmiaqcswf8jim-kail-0.6.0-bin/bin
patching script interpreter paths in /nix/store/k30x0q0pjz7gdxkibh3lmiaqcswf8jim-kail-0.6.0-bin
checking for references to /build in /nix/store/k30x0q0pjz7gdxkibh3lmiaqcswf8jim-kail-0.6.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/s7vp3li81qa35crh2hk38mfraw2l0qcw-kail-0.6.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s7vp3li81qa35crh2hk38mfraw2l0qcw-kail-0.6.0
/nix/store/s7vp3li81qa35crh2hk38mfraw2l0qcw-kail-0.6.0/share/go/src/github.com/boz/kail/_example/demo.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/s7vp3li81qa35crh2hk38mfraw2l0qcw-kail-0.6.0/share/go/src/github.com/boz/kail/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/s7vp3li81qa35crh2hk38mfraw2l0qcw-kail-0.6.0...
/nix/store/k30x0q0pjz7gdxkibh3lmiaqcswf8jim-kail-0.6.0-bin
```
