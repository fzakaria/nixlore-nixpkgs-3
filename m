From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.5 -> 1.1.6
Date: Sat, 21 Jul 2018 16:13:11 +0000
Message-ID: <43902.c406807007@nixpkgs.nixlore.dev>
In-Reply-To: <43902@nixpkgs.nixlore.dev>
References: <43902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43902#issuecomment-406807007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43902&attempt_id=0a11c64d-9bad-4ce8-8ce7-4deaeeb5a6dc)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6/lib/tiled/plugins/libflare.so
shrinking /nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6/lib/tiled/plugins/libpython.so
gzipping man pages under /nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6/lib  /nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6/bin
patching script interpreter paths in /nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6
checking for references to /build in /nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6...
postPatchMkspecs
postPatchMkspecs
/nix/store/is1c8jwmblb5gg5ffa65b48dv56xavc3-tiled-1.1.6
```
