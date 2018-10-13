From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-cairo: 1.4.1 -> 1.10.0
Date: Sat, 13 Oct 2018 13:59:29 +0000
Message-ID: <48321.c429544284@nixpkgs.nixlore.dev>
In-Reply-To: <48321@nixpkgs.nixlore.dev>
References: <48321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48321#issuecomment-429544284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48321&attempt_id=ff1d420f-b4ec-4efa-be25-6c31ab333a4e)

Attempted: guile-cairo

Partial log (click to expand)
```
make[2]: Leaving directory '/build/guile-cairo-1.10.0'
make[1]: Leaving directory '/build/guile-cairo-1.10.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ddkhszjxi68crbcbwv6h7wy3192gxklr-guile-cairo-1.10.0
shrinking /nix/store/ddkhszjxi68crbcbwv6h7wy3192gxklr-guile-cairo-1.10.0/lib/libguile-cairo.so.0.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddkhszjxi68crbcbwv6h7wy3192gxklr-guile-cairo-1.10.0/lib
patching script interpreter paths in /nix/store/ddkhszjxi68crbcbwv6h7wy3192gxklr-guile-cairo-1.10.0
checking for references to /build in /nix/store/ddkhszjxi68crbcbwv6h7wy3192gxklr-guile-cairo-1.10.0...
```
