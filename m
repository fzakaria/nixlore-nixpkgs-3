From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.2 -> 1.1.3
Date: Thu, 15 Mar 2018 17:08:09 +0000
Message-ID: <37123.c373451974@nixpkgs.nixlore.dev>
In-Reply-To: <37123@nixpkgs.nixlore.dev>
References: <37123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37123#issuecomment-373451974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37123&attempt_id=8009ffb3-e10a-4120-8b74-f2eaeafbc60f)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3/lib/tiled/plugins/libcsv.so
shrinking /nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3/lib/libtiled.so.1.0.0
gzipping man pages under /nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3/lib  /nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3/bin
patching script interpreter paths in /nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3
checking for references to /build in /nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/gh8gs310i066npyn0mkm3bji5k0ds90d-tiled-1.1.3
```
