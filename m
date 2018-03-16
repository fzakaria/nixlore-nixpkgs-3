From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update fontconfig and freetype
Date: Fri, 16 Mar 2018 00:39:36 +0000
Message-ID: <36371.c373566901@nixpkgs.nixlore.dev>
In-Reply-To: <36371@nixpkgs.nixlore.dev>
References: <36371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36371#issuecomment-373566901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36371&attempt_id=48d080aa-2108-4020-8053-b66046a088d3)

Attempted: fontconfig, freetype

The following builds were skipped because they don't evaluate on x86_64-darwin: grub2

Partial log (click to expand)
```
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pigg6m8xklgrxb0lml9hb2pl82ighl81-fontconfig-2.12.6-dev/lib
patching script interpreter paths in /nix/store/pigg6m8xklgrxb0lml9hb2pl82ighl81-fontconfig-2.12.6-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzk89phi693as3j0wnssvi5qn4pw1k3n-fontconfig-2.12.6-lib/lib
patching script interpreter paths in /nix/store/vzk89phi693as3j0wnssvi5qn4pw1k3n-fontconfig-2.12.6-lib
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6ckaayx9giijqb2n32kdrl3prbvj0g3r-fontconfig-2.12.6
/nix/store/w3bcmg4k1fvbywxv5v7dj5zw8xf6dwx3-fontconfig-2.12.6-bin
/nix/store/5fxb0wnr1343k4xxig6barl8h73a1h75-freetype-2.9
```
