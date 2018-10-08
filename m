From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-fancy: unstable-2017-12-14 -> unstable-2018-08-27
Date: Mon, 08 Oct 2018 10:05:36 +0000
Message-ID: <47974.c427780944@nixpkgs.nixlore.dev>
In-Reply-To: <47974@nixpkgs.nixlore.dev>
References: <47974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47974#issuecomment-427780944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47974&attempt_id=7927e40d-0b67-4a3e-8e76-453b5433bc75)

Attempted: i3lock-fancy

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/66z7s5az4mfb1sjznwkghh8gzavgdlwx-i3lock-fancy-unstable-2018-08-27_revf2e9bdd
gzipping man pages under /nix/store/66z7s5az4mfb1sjznwkghh8gzavgdlwx-i3lock-fancy-unstable-2018-08-27_revf2e9bdd/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/66z7s5az4mfb1sjznwkghh8gzavgdlwx-i3lock-fancy-unstable-2018-08-27_revf2e9bdd/bin
patching script interpreter paths in /nix/store/66z7s5az4mfb1sjznwkghh8gzavgdlwx-i3lock-fancy-unstable-2018-08-27_revf2e9bdd
/nix/store/66z7s5az4mfb1sjznwkghh8gzavgdlwx-i3lock-fancy-unstable-2018-08-27_revf2e9bdd/bin/i3lock-fancy: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/66z7s5az4mfb1sjznwkghh8gzavgdlwx-i3lock-fancy-unstable-2018-08-27_revf2e9bdd...
/nix/store/66z7s5az4mfb1sjznwkghh8gzavgdlwx-i3lock-fancy-unstable-2018-08-27_revf2e9bdd
```
