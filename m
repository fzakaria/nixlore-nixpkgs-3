From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crispyDoom: 5.2 -> 5.3
Date: Fri, 17 Aug 2018 12:03:07 +0000
Message-ID: <45248.c413843955@nixpkgs.nixlore.dev>
In-Reply-To: <45248@nixpkgs.nixlore.dev>
References: <45248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45248#issuecomment-413843955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45248&attempt_id=69666eaa-1868-4901-8568-6c41358d2bb1)

Attempted: crispyDoom

Partial log (click to expand)
```
make[1]: Leaving directory '/build/crispy-doom-crispy-doom-5.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vq4ni5kvffnfjdp194x10prxmbx3d1ps-crispy-doom-5.3
shrinking /nix/store/vq4ni5kvffnfjdp194x10prxmbx3d1ps-crispy-doom-5.3/bin/crispy-doom-setup
shrinking /nix/store/vq4ni5kvffnfjdp194x10prxmbx3d1ps-crispy-doom-5.3/bin/crispy-doom
shrinking /nix/store/vq4ni5kvffnfjdp194x10prxmbx3d1ps-crispy-doom-5.3/bin/crispy-server
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vq4ni5kvffnfjdp194x10prxmbx3d1ps-crispy-doom-5.3/bin
patching script interpreter paths in /nix/store/vq4ni5kvffnfjdp194x10prxmbx3d1ps-crispy-doom-5.3
checking for references to /build in /nix/store/vq4ni5kvffnfjdp194x10prxmbx3d1ps-crispy-doom-5.3...
```
