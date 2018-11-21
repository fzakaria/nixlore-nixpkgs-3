From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Go cross compilation preparation
Date: Wed, 21 Nov 2018 18:16:16 +0000
Message-ID: <50885.c440763161@nixpkgs.nixlore.dev>
In-Reply-To: <50885@nixpkgs.nixlore.dev>
References: <50885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50885#issuecomment-440763161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50885&attempt_id=12e1ea50-e9cb-4bc5-ac5a-776a9eb541a2)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sbr79xbqxdzwnikqzp1w203fnha70zp8-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/sbr79xbqxdzwnikqzp1w203fnha70zp8-direnv-2.17.0-bin
checking for references to /build/ in /nix/store/sbr79xbqxdzwnikqzp1w203fnha70zp8-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/3dmkr1iq9av12dbdh4qmwfpi5z65abrh-direnv-2.17.0
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3dmkr1iq9av12dbdh4qmwfpi5z65abrh-direnv-2.17.0
checking for references to /build/ in /nix/store/3dmkr1iq9av12dbdh4qmwfpi5z65abrh-direnv-2.17.0...
/nix/store/sbr79xbqxdzwnikqzp1w203fnha70zp8-direnv-2.17.0-bin
```
