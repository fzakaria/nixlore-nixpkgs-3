From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.2.0 -> 1.2.1
Date: Wed, 14 Nov 2018 21:45:54 +0000
Message-ID: <50370.c438830216@nixpkgs.nixlore.dev>
In-Reply-To: <50370@nixpkgs.nixlore.dev>
References: <50370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50370#issuecomment-438830216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50370&attempt_id=c296ef0f-4ad4-4c71-a6af-8dd5a8227e77)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1/lib/tiled/plugins/libcsv.so
shrinking /nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1/lib/libtiled.so.1.0.0
gzipping man pages under /nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1/lib  /nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1/bin
patching script interpreter paths in /nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1
checking for references to /build in /nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/w68y88fwrnsn60689sg8b8vrkwvvh3vk-tiled-1.2.1
```
