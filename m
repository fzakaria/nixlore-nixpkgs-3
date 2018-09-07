From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin-mutter: init at 3.20.34
Date: Fri, 07 Sep 2018 14:07:21 +0000
Message-ID: <46315.c419450647@nixpkgs.nixlore.dev>
In-Reply-To: <46315@nixpkgs.nixlore.dev>
References: <46315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46315#issuecomment-419450647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46315&attempt_id=745014dc-7401-471e-847e-a2d72d21adb9)

Attempted: cogl, clutter, deepin.deepin-mutter

Partial log (click to expand)
```
shrinking /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34/lib/libdeepin-mutter.so.0.0.0
shrinking /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34/lib/deepin-mutter/plugins/default.so
gzipping man pages under /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34/lib  /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34/libexec  /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34/bin
patching script interpreter paths in /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34
checking for references to /build in /nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34...
/nix/store/5q46qx4a6pha3c3gyr5g8b4zsd7w7f3v-cogl-1.22.2
/nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2
/nix/store/gmzcrlsk6kyifgkcwd9jh8jpnfy11vr7-deepin-mutter-3.20.34
```
