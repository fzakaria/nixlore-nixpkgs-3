From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: fix hang on reconfiguring audio
Date: Sun, 21 Oct 2018 14:21:32 +0000
Message-ID: <48774.c431672967@nixpkgs.nixlore.dev>
In-Reply-To: <48774@nixpkgs.nixlore.dev>
References: <48774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48774#issuecomment-431672967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48774&attempt_id=2cb6ad47-4e40-471c-a776-7a8591b435ec)

Attempted: mumble

Partial log (click to expand)
```
shrinking /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19/lib/libcelt0.so.0.11.0
shrinking /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19/lib/liblink.so
shrinking /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19/lib/libmanual.so
shrinking /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19/lib/libmumble.so.1.2.19
gzipping man pages under /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19/lib  /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19/bin
patching script interpreter paths in /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19
checking for references to /build in /nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19...
/nix/store/7pmzaycw1i1x670a0gcmmz208076pn4l-mumble-1.2.19
```
