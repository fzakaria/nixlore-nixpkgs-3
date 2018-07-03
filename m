From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: 0.18.0 -> 0.18.1
Date: Tue, 03 Jul 2018 22:14:54 +0000
Message-ID: <42949.c402307604@nixpkgs.nixlore.dev>
In-Reply-To: <42949@nixpkgs.nixlore.dev>
References: <42949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42949#issuecomment-402307604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42949&attempt_id=d0e12847-a44e-4dd1-893c-9ea7beb94b67)

Attempted: stellarium

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j202zr3a8dmqqj51z5ylqc61yxca75i4-stellarium-0.18.1
shrinking /nix/store/j202zr3a8dmqqj51z5ylqc61yxca75i4-stellarium-0.18.1/bin/.stellarium-wrapped
gzipping man pages under /nix/store/j202zr3a8dmqqj51z5ylqc61yxca75i4-stellarium-0.18.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j202zr3a8dmqqj51z5ylqc61yxca75i4-stellarium-0.18.1/bin
patching script interpreter paths in /nix/store/j202zr3a8dmqqj51z5ylqc61yxca75i4-stellarium-0.18.1
checking for references to /build in /nix/store/j202zr3a8dmqqj51z5ylqc61yxca75i4-stellarium-0.18.1...
postPatchMkspecs
```
