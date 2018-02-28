From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioneer: 20171001 -> 20180203
Date: Wed, 28 Feb 2018 03:31:43 +0000
Message-ID: <35966.c369110061@nixpkgs.nixlore.dev>
In-Reply-To: <35966@nixpkgs.nixlore.dev>
References: <35966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35966#issuecomment-369110061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35966&attempt_id=f103ae8e-5f3f-455c-ba92-b1d4511f082d)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-pioneer-20180203.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cdss984bbgybydbx2y0vsih49759cigd-pioneer-20180203
shrinking /nix/store/cdss984bbgybydbx2y0vsih49759cigd-pioneer-20180203/bin/pioneer
shrinking /nix/store/cdss984bbgybydbx2y0vsih49759cigd-pioneer-20180203/bin/modelcompiler
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cdss984bbgybydbx2y0vsih49759cigd-pioneer-20180203/bin 
patching script interpreter paths in /nix/store/cdss984bbgybydbx2y0vsih49759cigd-pioneer-20180203
checking for references to /tmp/nix-build-pioneer-20180203.drv-0 in /nix/store/cdss984bbgybydbx2y0vsih49759cigd-pioneer-20180203...
/nix/store/cdss984bbgybydbx2y0vsih49759cigd-pioneer-20180203
```
