From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Add Rtree library
Date: Tue, 03 Apr 2018 15:34:23 +0000
Message-ID: <36760.c378293438@nixpkgs.nixlore.dev>
In-Reply-To: <36760@nixpkgs.nixlore.dev>
References: <36760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36760#issuecomment-378293438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36760&attempt_id=2d2b60b8-9a88-4fb8-915b-2f7f67750202)

Attempted: python2.pkgs.Rtree, python3.pkgs.Rtree

Partial log (click to expand)
```
Successfully installed Rtree-0.8.3
/build/Rtree-0.8.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wlfbkxskz804izli29fs6qdc251ls4kd-python3.6-Rtree-0.8.3
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wlfbkxskz804izli29fs6qdc251ls4kd-python3.6-Rtree-0.8.3/lib
patching script interpreter paths in /nix/store/wlfbkxskz804izli29fs6qdc251ls4kd-python3.6-Rtree-0.8.3
checking for references to /build in /nix/store/wlfbkxskz804izli29fs6qdc251ls4kd-python3.6-Rtree-0.8.3...
/nix/store/y10ybjlpizqjml5i62m3691nw5q2xk6j-python2.7-Rtree-0.8.3
/nix/store/wlfbkxskz804izli29fs6qdc251ls4kd-python3.6-Rtree-0.8.3
```
