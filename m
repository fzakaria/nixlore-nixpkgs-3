From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xosview2: 2.2.2 -> 2.3.0
Date: Sat, 17 Nov 2018 23:55:33 +0000
Message-ID: <50533.c439656467@nixpkgs.nixlore.dev>
In-Reply-To: <50533@nixpkgs.nixlore.dev>
References: <50533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50533#issuecomment-439656467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50533&attempt_id=35b9336e-8c12-4811-8393-e16543d7868b)

Attempted: xosview2

Partial log (click to expand)
```
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 0755 ./xosview /nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0/bin/xosview2
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 0644 ./xosview.1 /nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0/share/man/man1/xosview2.1
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 0644 ./README /nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0/share/doc/xosview2/
/nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 0644 ./Xdefaults /nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0/share/X11/app-defaults/XOsview2
post-installation fixup
gzipping man pages under /nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0/bin
patching script interpreter paths in /nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0
/nix/store/5xy5flvvd68kqmzphay19lryj1p92538-xosview2-2.3.0
```
