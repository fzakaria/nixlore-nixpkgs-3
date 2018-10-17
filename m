From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwacom: 0.29 -> 0.31
Date: Wed, 17 Oct 2018 10:51:42 +0000
Message-ID: <48381.c430582173@nixpkgs.nixlore.dev>
In-Reply-To: <48381@nixpkgs.nixlore.dev>
References: <48381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48381#issuecomment-430582173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48381&attempt_id=4f76080e-c2ae-401c-8ea1-79690296a787)

Attempted: libwacom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31
shrinking /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31/bin/libwacom-list-local-devices
shrinking /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31/lib/libwacom.so.2.6.1
gzipping man pages under /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31/lib  /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31/bin
patching script interpreter paths in /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31
checking for references to /build in /nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31...
/nix/store/jl6c37zwg699lj1p0wih2zwmisvzkr8w-libwacom-0.31
```
