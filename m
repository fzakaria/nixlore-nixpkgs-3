From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.m17n: 1.3.4 -> 1.4.1
Date: Sat, 10 Nov 2018 00:11:51 +0000
Message-ID: <50089.c437534085@nixpkgs.nixlore.dev>
In-Reply-To: <50089@nixpkgs.nixlore.dev>
References: <50089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50089#issuecomment-437534085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50089&attempt_id=0fb5ade4-1a15-4b27-b55e-184c27eddc87)

Attempted: ibus-engines.m17n

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x2wybcsgmk2rg09a8q3rzpr7byj2lsfq-ibus-m17n-1.4.1
shrinking /nix/store/x2wybcsgmk2rg09a8q3rzpr7byj2lsfq-ibus-m17n-1.4.1/libexec/ibus-engine-m17n
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2wybcsgmk2rg09a8q3rzpr7byj2lsfq-ibus-m17n-1.4.1/libexec
patching script interpreter paths in /nix/store/x2wybcsgmk2rg09a8q3rzpr7byj2lsfq-ibus-m17n-1.4.1
checking for references to /build in /nix/store/x2wybcsgmk2rg09a8q3rzpr7byj2lsfq-ibus-m17n-1.4.1...
```
