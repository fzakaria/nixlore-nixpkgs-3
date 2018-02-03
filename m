From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librsvg: 2.40.18 -> 2.42.0
Date: Sat, 03 Feb 2018 19:31:54 +0000
Message-ID: <34083.c362847516@nixpkgs.nixlore.dev>
In-Reply-To: <34083@nixpkgs.nixlore.dev>
References: <34083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34083#issuecomment-362847516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34083&attempt_id=929172bc-b8f7-405d-94ba-2f722f78b0b4)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6yd3p45gwkcd2ra9flbi2frpv7qf9b7-librsvg-2.42.2/lib  /nix/store/m6yd3p45gwkcd2ra9flbi2frpv7qf9b7-librsvg-2.42.2/bin
patching script interpreter paths in /nix/store/m6yd3p45gwkcd2ra9flbi2frpv7qf9b7-librsvg-2.42.2
checking for references to /build in /nix/store/m6yd3p45gwkcd2ra9flbi2frpv7qf9b7-librsvg-2.42.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/8iql5834grq86ic6b3aki7d2x6swx5ax-librsvg-2.42.2-dev
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8iql5834grq86ic6b3aki7d2x6swx5ax-librsvg-2.42.2-dev/lib
patching script interpreter paths in /nix/store/8iql5834grq86ic6b3aki7d2x6swx5ax-librsvg-2.42.2-dev
checking for references to /build in /nix/store/8iql5834grq86ic6b3aki7d2x6swx5ax-librsvg-2.42.2-dev...
/nix/store/m6yd3p45gwkcd2ra9flbi2frpv7qf9b7-librsvg-2.42.2
```
