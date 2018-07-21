From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Drop_geoclue1_&_geoclue2:_2.4.8_=E2=86=92_2.4.1?= =?utf-8?q?0?=
Date: Sat, 21 Jul 2018 01:44:20 +0000
Message-ID: <43868.c406762128@nixpkgs.nixlore.dev>
In-Reply-To: <43868@nixpkgs.nixlore.dev>
References: <43868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43868#issuecomment-406762128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43868&attempt_id=c9ab0289-1993-4636-8983-d396526163d3)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6agxwyvzmaxphgnhfv53qfqbcxk0kiyq-geoclue-2.4.10-dev
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6agxwyvzmaxphgnhfv53qfqbcxk0kiyq-geoclue-2.4.10-dev/lib
patching script interpreter paths in /nix/store/6agxwyvzmaxphgnhfv53qfqbcxk0kiyq-geoclue-2.4.10-dev
checking for references to /build in /nix/store/6agxwyvzmaxphgnhfv53qfqbcxk0kiyq-geoclue-2.4.10-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/jgn3c98089sh3i9343wif7lhq3fn5mdb-geoclue-2.4.10-devdoc
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jgn3c98089sh3i9343wif7lhq3fn5mdb-geoclue-2.4.10-devdoc
checking for references to /build in /nix/store/jgn3c98089sh3i9343wif7lhq3fn5mdb-geoclue-2.4.10-devdoc...
/nix/store/r2xi6wzmlii2nw4xkpq49i5adwalh7ha-geoclue-2.4.10
```
