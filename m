From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythia: 8.226 -> 8.235, enable lhapdf6 plugin
Date: Thu, 26 Apr 2018 22:47:12 +0000
Message-ID: <39577.c384811963@nixpkgs.nixlore.dev>
In-Reply-To: <39577@nixpkgs.nixlore.dev>
References: <39577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39577#issuecomment-384811963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39577&attempt_id=1c8dccc8-a4bb-4728-8b7f-521c65839293)

Attempted: pythia, sacrifice

Partial log (click to expand)
```
/nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0
make[1]: Leaving directory '/build/Sacrifice-1.0.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0
shrinking /nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0/bin/.run-pythia-wrapped
shrinking /nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0/lib/SacrificePlugin.so.0.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0/lib  /nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0/bin
patching script interpreter paths in /nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0
checking for references to /build in /nix/store/2qzgxma9knpnli09cdsyvzqsh81cz1r5-sacrifice-1.0.0...
```
