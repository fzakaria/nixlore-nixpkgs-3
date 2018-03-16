From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.5.0 -> 0.6.0
Date: Fri, 16 Mar 2018 13:36:29 +0000
Message-ID: <37171.c373715001@nixpkgs.nixlore.dev>
In-Reply-To: <37171@nixpkgs.nixlore.dev>
References: <37171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37171#issuecomment-373715001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37171&attempt_id=1b44ec35-3dcd-47f3-bf9e-76852baa0419)

Attempted: dehydrated

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2n62s6kk5x5j0hvj8nwfj8rm5f5h60x-dehydrated-0.6.0/bin
patching script interpreter paths in /nix/store/p2n62s6kk5x5j0hvj8nwfj8rm5f5h60x-dehydrated-0.6.0
/nix/store/p2n62s6kk5x5j0hvj8nwfj8rm5f5h60x-dehydrated-0.6.0/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/p2n62s6kk5x5j0hvj8nwfj8rm5f5h60x-dehydrated-0.6.0
```
