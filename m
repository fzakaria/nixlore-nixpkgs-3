From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proverif: 1.97pl1 -> 2.00
Date: Tue, 22 May 2018 11:08:25 +0000
Message-ID: <40911.c390952106@nixpkgs.nixlore.dev>
In-Reply-To: <40911@nixpkgs.nixlore.dev>
References: <40911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40911#issuecomment-390952106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40911&attempt_id=c8b4ca30-1104-4826-858e-435fefbaa5b8)

Attempted: proverif

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0q1rndq2zrgys5mymd33q14lvq6dfaq7-proverif-2.00
shrinking /nix/store/0q1rndq2zrgys5mymd33q14lvq6dfaq7-proverif-2.00/bin/proveriftotex
shrinking /nix/store/0q1rndq2zrgys5mymd33q14lvq6dfaq7-proverif-2.00/bin/proverif
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0q1rndq2zrgys5mymd33q14lvq6dfaq7-proverif-2.00/bin
patching script interpreter paths in /nix/store/0q1rndq2zrgys5mymd33q14lvq6dfaq7-proverif-2.00
checking for references to /build in /nix/store/0q1rndq2zrgys5mymd33q14lvq6dfaq7-proverif-2.00...
/nix/store/0q1rndq2zrgys5mymd33q14lvq6dfaq7-proverif-2.00
```
