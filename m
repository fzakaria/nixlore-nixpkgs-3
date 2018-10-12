From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-fancy: unstable-2017-12-14 -> unstable-2018-08-27
Date: Fri, 12 Oct 2018 21:15:46 +0000
Message-ID: <47974.c429464566@nixpkgs.nixlore.dev>
In-Reply-To: <47974@nixpkgs.nixlore.dev>
References: <47974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47974#issuecomment-429464566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47974&attempt_id=d326e9d5-1495-48dd-bc31-a8b59f083a11)

Attempted: i3lock-fancy

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ik29sgbdn81yga7f4fn9b3d7sprvzv7-i3lock-fancy-unstable-2018-08-27
gzipping man pages under /nix/store/5ik29sgbdn81yga7f4fn9b3d7sprvzv7-i3lock-fancy-unstable-2018-08-27/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ik29sgbdn81yga7f4fn9b3d7sprvzv7-i3lock-fancy-unstable-2018-08-27/bin
patching script interpreter paths in /nix/store/5ik29sgbdn81yga7f4fn9b3d7sprvzv7-i3lock-fancy-unstable-2018-08-27
/nix/store/5ik29sgbdn81yga7f4fn9b3d7sprvzv7-i3lock-fancy-unstable-2018-08-27/bin/i3lock-fancy: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5ik29sgbdn81yga7f4fn9b3d7sprvzv7-i3lock-fancy-unstable-2018-08-27...
/nix/store/5ik29sgbdn81yga7f4fn9b3d7sprvzv7-i3lock-fancy-unstable-2018-08-27
```
