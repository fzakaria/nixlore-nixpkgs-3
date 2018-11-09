From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: 1.3.1 -> 1.3.3
Date: Fri, 09 Nov 2018 21:31:40 +0000
Message-ID: <50070.c437501531@nixpkgs.nixlore.dev>
In-Reply-To: <50070@nixpkgs.nixlore.dev>
References: <50070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50070#issuecomment-437501531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50070&attempt_id=b3ffcdb0-7468-4ce5-a411-156813acc266)

Attempted: kdeconnect

Partial log (click to expand)
```
shrinking /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3/lib/qt-5.11/plugins/kdeconnect/kdeconnect_ping.so
shrinking /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3/lib/qt-5.11/plugins/kf5/kio/kdeconnect.so
shrinking /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3/lib/qt-5.11/plugins/kcm_kdeconnect.so
shrinking /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3/lib/libkdeconnectcore.so.1.3.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3/lib  /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3/bin
patching script interpreter paths in /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3
checking for references to /build in /nix/store/g0cc5nsbkwiyw3cdfvc1dk2nxqqnjahv-kdeconnect-1.3.3...
postPatchMkspecs
postPatchMkspecs
```
