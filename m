From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile: Backport cross fixes
Date: Sun, 13 May 2018 16:00:57 +0000
Message-ID: <40445.c388637203@nixpkgs.nixlore.dev>
In-Reply-To: <40445@nixpkgs.nixlore.dev>
References: <40445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40445#issuecomment-388637203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40445&attempt_id=06e00896-f0d0-438b-b075-f0e65fd0c3f2)

Attempted: guile

Partial log (click to expand)
```
cannot find section .dynstr
shrinking RPATHs of ELF executables and libraries in /nix/store/1la1j5p0wz4qd55sngs50h07zrs53hyb-guile-2.2.3-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1la1j5p0wz4qd55sngs50h07zrs53hyb-guile-2.2.3-dev/lib
patching script interpreter paths in /nix/store/1la1j5p0wz4qd55sngs50h07zrs53hyb-guile-2.2.3-dev
checking for references to /build in /nix/store/1la1j5p0wz4qd55sngs50h07zrs53hyb-guile-2.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/kb9q389sn0s5zf38b9nh7n7wg4akqjhv-guile-2.2.3-info
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/kb9q389sn0s5zf38b9nh7n7wg4akqjhv-guile-2.2.3-info
checking for references to /build in /nix/store/kb9q389sn0s5zf38b9nh7n7wg4akqjhv-guile-2.2.3-info...
```
