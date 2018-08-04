From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprice32: unstable-2018-02-10 -> unstable-2018-03-05
Date: Sat, 04 Aug 2018 20:19:16 +0000
Message-ID: <44462.c410475109@nixpkgs.nixlore.dev>
In-Reply-To: <44462@nixpkgs.nixlore.dev>
References: <44462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44462#issuecomment-410475109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44462&attempt_id=6fc474c4-9b1a-4a74-8191-bad1c695a330)

Attempted: caprice32

Partial log (click to expand)
```
cp -r resources rom /nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05//share/caprice32
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05
shrinking /nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05/bin/cap32
gzipping man pages under /nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05/bin
patching script interpreter paths in /nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05
checking for references to /build in /nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05...
/nix/store/jl55i8mpiwllrywvvqazi0c5zrxagnmj-caprice32-unstable-2018-03-05
```
