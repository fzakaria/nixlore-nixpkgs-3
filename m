From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: Add extraModules config option
Date: Thu, 18 Oct 2018 07:42:14 +0000
Message-ID: <48639.c430907924@nixpkgs.nixlore.dev>
In-Reply-To: <48639@nixpkgs.nixlore.dev>
References: <48639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48639#issuecomment-430907924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48639&attempt_id=795a7721-2339-45c9-866b-5bb555f29a63)

Attempted: pulseaudio-modules-bt

Partial log (click to expand)
```
shrinking /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/module-bluez5-device.so
shrinking /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/module-bluez5-discover.so
shrinking /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/libbluez5-util.so
shrinking /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/libldacBT_abr.so
shrinking /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/libldacBT_enc.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16/lib
patching script interpreter paths in /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16
checking for references to /build in /nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16...
/nix/store/7qmn9dxvl6c7jjfjgvqs9jhi8flfiz1l-pulseaudio-modules-bt-unstable-2018-10-16
```
