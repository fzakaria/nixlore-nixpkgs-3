From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin-mutter: init at 3.20.34
Date: Fri, 07 Sep 2018 14:03:24 +0000
Message-ID: <46315.c419449478@nixpkgs.nixlore.dev>
In-Reply-To: <46315@nixpkgs.nixlore.dev>
References: <46315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46315#issuecomment-419449478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46315&attempt_id=5a76c8fe-7869-40be-9997-d97523aa5286)

Attempted: clutter, cogl

Partial log (click to expand)
```
Removing /nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2/share/gtk-doc
rmdir: failed to remove '/nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2
shrinking /nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2/lib/libclutter-1.0.so.0.2600.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2/lib
patching script interpreter paths in /nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2
checking for references to /build in /nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2...
/nix/store/ickd4k1zbwdigsm6nvy6jymssbck6anw-clutter-1.26.2
/nix/store/5q46qx4a6pha3c3gyr5g8b4zsd7w7f3v-cogl-1.22.2
```
