From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.11-c -> 2.12.c
Date: Tue, 02 Oct 2018 19:02:49 +0000
Message-ID: <47674.c426392899@nixpkgs.nixlore.dev>
In-Reply-To: <47674@nixpkgs.nixlore.dev>
References: <47674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47674#issuecomment-426392899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47674&attempt_id=1435ef44-2dfc-4a95-9ecb-0db6c35d888f)

Attempted: i3lock-color, i3lock-fancy

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rg98lkr6kjfiff1nj2b43b6krm1bpvp7-i3lock-fancy-unstable-2017-12-14_rev3734fba
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rg98lkr6kjfiff1nj2b43b6krm1bpvp7-i3lock-fancy-unstable-2017-12-14_rev3734fba/bin
patching script interpreter paths in /nix/store/rg98lkr6kjfiff1nj2b43b6krm1bpvp7-i3lock-fancy-unstable-2017-12-14_rev3734fba
/nix/store/rg98lkr6kjfiff1nj2b43b6krm1bpvp7-i3lock-fancy-unstable-2017-12-14_rev3734fba/bin/i3lock-fancy: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/rg98lkr6kjfiff1nj2b43b6krm1bpvp7-i3lock-fancy-unstable-2017-12-14_rev3734fba...
/nix/store/f71ag753hfvykrnc508xhdai28zp2m0v-i3lock-color-2.12.c
/nix/store/rg98lkr6kjfiff1nj2b43b6krm1bpvp7-i3lock-fancy-unstable-2017-12-14_rev3734fba
```
