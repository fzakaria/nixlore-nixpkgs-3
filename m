From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-control-center: 1.20.3 -> 1.21.0
Date: Wed, 18 Jul 2018 17:17:36 +0000
Message-ID: <43748.c406008168@nixpkgs.nixlore.dev>
In-Reply-To: <43748@nixpkgs.nixlore.dev>
References: <43748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43748#issuecomment-406008168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43748&attempt_id=c8cc65a0-ac0a-4f61-abb6-a22ac13d0077)

Attempted: mate.mate-control-center

Partial log (click to expand)
```
shrinking /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/lib/libmate-slab.so.0.0.0
shrinking /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/lib/window-manager-settings/libmarco.so
shrinking /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/lib/libmate-window-settings.so.1.0.0
gzipping man pages under /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/lib  /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/bin  /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/sbin
patching script interpreter paths in /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0
checking for references to /build in /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0...
moving /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/sbin/* to /nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0/bin
/nix/store/89cjx1bk2fvjv0rcvhl7sfzhs7a9sk3q-mate-control-center-1.21.0
```
