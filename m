From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: nuke reference to stdenv.cc, small clean up
Date: Fri, 02 Nov 2018 01:23:16 +0000
Message-ID: <49622.c435240975@nixpkgs.nixlore.dev>
In-Reply-To: <49622@nixpkgs.nixlore.dev>
References: <49622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49622#issuecomment-435240975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49622&attempt_id=c443b6ed-99c5-4caf-a3cd-b0e7ead65d55)

Attempted: polybar

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1
shrinking /nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1/bin/polybar-msg
shrinking /nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1/bin/polybar
gzipping man pages under /nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1/bin
patching script interpreter paths in /nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1
checking for references to /build in /nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1...
/nix/store/v9wn4frsa2amm85b01rj8kf7m5n197zd-polybar-3.2.1
```
