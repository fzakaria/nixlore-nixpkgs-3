From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl/tk: 8.6.6 -> 8.6.8 and create library symlink
Date: Sun, 21 Oct 2018 21:13:02 +0000
Message-ID: <35069.c431704418@nixpkgs.nixlore.dev>
In-Reply-To: <35069@nixpkgs.nixlore.dev>
References: <35069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35069#issuecomment-431704418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35069&attempt_id=6e470fc3-8c19-4aed-92d0-f3fc19f4e31f)

Attempted: tcl, tk, scid-vs-pc

Partial log (click to expand)
```
shrinking /nix/store/zws0vgzca4abn7r5d09kqz5g0nmyic1q-scid-vs-pc-4.18.1/bin/scmerge
shrinking /nix/store/zws0vgzca4abn7r5d09kqz5g0nmyic1q-scid-vs-pc-4.18.1/bin/tcscid
shrinking /nix/store/zws0vgzca4abn7r5d09kqz5g0nmyic1q-scid-vs-pc-4.18.1/bin/tkscid
shrinking /nix/store/zws0vgzca4abn7r5d09kqz5g0nmyic1q-scid-vs-pc-4.18.1/bin/pgnscid
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zws0vgzca4abn7r5d09kqz5g0nmyic1q-scid-vs-pc-4.18.1/bin
checking for references to /build in /nix/store/zws0vgzca4abn7r5d09kqz5g0nmyic1q-scid-vs-pc-4.18.1...
/nix/store/m21y13vl4xrss8lk85c70rh1xl6r452c-tcl-8.6.8
/nix/store/5ypfhl04f8qzfhdcaddi2mak7wi3vrf5-tk-8.6.8
/nix/store/zws0vgzca4abn7r5d09kqz5g0nmyic1q-scid-vs-pc-4.18.1
```
