From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: 1.14.2 -> 1.16.0
Date: Tue, 27 Feb 2018 05:47:41 +0000
Message-ID: <35785.c368755180@nixpkgs.nixlore.dev>
In-Reply-To: <35785@nixpkgs.nixlore.dev>
References: <35785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35785#issuecomment-368755180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35785&attempt_id=e7863896-f224-4c65-b2e1-9b736d07b58b)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss3gvjck9vpr8q7y86j29z22a6jir41p-libmbim-1.16.0-dev/lib
patching script interpreter paths in /nix/store/ss3gvjck9vpr8q7y86j29z22a6jir41p-libmbim-1.16.0-dev
checking for references to /build in /nix/store/ss3gvjck9vpr8q7y86j29z22a6jir41p-libmbim-1.16.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/nrg2nlwd6qbcp2q7winbfmr5zw36fc7s-libmbim-1.16.0-man
gzipping man pages under /nix/store/nrg2nlwd6qbcp2q7winbfmr5zw36fc7s-libmbim-1.16.0-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/nrg2nlwd6qbcp2q7winbfmr5zw36fc7s-libmbim-1.16.0-man
checking for references to /build in /nix/store/nrg2nlwd6qbcp2q7winbfmr5zw36fc7s-libmbim-1.16.0-man...
/nix/store/famnngkgzymp2qb3i5vc3a5pa91n64ai-libmbim-1.16.0
```
