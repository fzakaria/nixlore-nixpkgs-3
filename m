From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: 0.16.6712 -> 0.17
Date: Sat, 02 Jun 2018 18:52:38 +0000
Message-ID: <41139.c394108655@nixpkgs.nixlore.dev>
In-Reply-To: <41139@nixpkgs.nixlore.dev>
References: <41139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41139#issuecomment-394108655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41139&attempt_id=62f294a9-2447-4365-80c8-4cb9f703be91)

Attempted: medfile, freecad

Partial log (click to expand)
```
shrinking /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/lib/FreeCAD.so
shrinking /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/lib/ImageGui.so
shrinking /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/lib/PointsGui.so
shrinking /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/lib/libSMESHDS.so
shrinking /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/lib/FreeCADGui.so
shrinking /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/lib/libFreeCADGui.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/lib  /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17/bin
patching script interpreter paths in /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17
checking for references to /build in /nix/store/slxnnrh0lvy22knrza0spi0pik4fzwv0-freecad-0.17...
```
