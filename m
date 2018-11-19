From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.85.0 -> 0.86.0
Date: Mon, 19 Nov 2018 20:36:04 +0000
Message-ID: <50779.c440033061@nixpkgs.nixlore.dev>
In-Reply-To: <50779@nixpkgs.nixlore.dev>
References: <50779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50779#issuecomment-440033061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50779&attempt_id=2caf02a7-0e6f-4e34-952e-b1e1cf3a8bd6)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p306pf477wqm7x3whqsvnj95qbwbm6ly-flow-0.86.0
shrinking /nix/store/p306pf477wqm7x3whqsvnj95qbwbm6ly-flow-0.86.0/bin/flow
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p306pf477wqm7x3whqsvnj95qbwbm6ly-flow-0.86.0/bin
patching script interpreter paths in /nix/store/p306pf477wqm7x3whqsvnj95qbwbm6ly-flow-0.86.0
checking for references to /build in /nix/store/p306pf477wqm7x3whqsvnj95qbwbm6ly-flow-0.86.0...
/nix/store/p306pf477wqm7x3whqsvnj95qbwbm6ly-flow-0.86.0
```
