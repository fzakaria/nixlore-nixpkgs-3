From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: remove patch that's no longer needed (PR merged)
Date: Thu, 07 Jun 2018 19:13:29 +0000
Message-ID: <41639.c395533169@nixpkgs.nixlore.dev>
In-Reply-To: <41639@nixpkgs.nixlore.dev>
References: <41639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41639#issuecomment-395533169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41639&attempt_id=9fde9834-7c71-4ee8-87bf-d0e17200f411)

Attempted: openblas

Partial log (click to expand)
```
Generating openblas.pc in /nix/store/aybfrfn64a0661qwvwkjm5hdw2rg4bnb-openblas-0.3.0/lib/pkgconfig
Generating OpenBLASConfig.cmake in /nix/store/aybfrfn64a0661qwvwkjm5hdw2rg4bnb-openblas-0.3.0/lib/cmake/openblas
Generating OpenBLASConfigVersion.cmake in /nix/store/aybfrfn64a0661qwvwkjm5hdw2rg4bnb-openblas-0.3.0/lib/cmake/openblas
Install OK!
make[1]: Leaving directory '/private/tmp/nix-build-openblas-0.3.0.drv-0/OpenBLAS-0.3.0'
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aybfrfn64a0661qwvwkjm5hdw2rg4bnb-openblas-0.3.0/lib  /nix/store/aybfrfn64a0661qwvwkjm5hdw2rg4bnb-openblas-0.3.0/bin
patching script interpreter paths in /nix/store/aybfrfn64a0661qwvwkjm5hdw2rg4bnb-openblas-0.3.0
/nix/store/aybfrfn64a0661qwvwkjm5hdw2rg4bnb-openblas-0.3.0
```
