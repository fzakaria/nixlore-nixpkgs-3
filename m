From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcov: 34 -> 35
Date: Fri, 27 Apr 2018 22:15:14 +0000
Message-ID: <39624.c385107790@nixpkgs.nixlore.dev>
In-Reply-To: <39624@nixpkgs.nixlore.dev>
References: <39624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39624#issuecomment-385107790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39624&attempt_id=49ea1849-53ca-4e37-bfed-177fb427ce7d)

Attempted: kcov

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35
shrinking /nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35/bin/kcov-system-daemon
shrinking /nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35/bin/kcov
gzipping man pages under /nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35/bin
patching script interpreter paths in /nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35
checking for references to /build in /nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35...
/nix/store/wh0x01sxfbm64calqzi0bnzm6hw3icrz-kcov-35
```
