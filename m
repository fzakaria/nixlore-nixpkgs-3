From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] media-player-info: 23 -> 24
Date: Fri, 24 Aug 2018 07:57:27 +0000
Message-ID: <45556.c415683095@nixpkgs.nixlore.dev>
In-Reply-To: <45556@nixpkgs.nixlore.dev>
References: <45556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45556#issuecomment-415683095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45556&attempt_id=8632054f-6495-4aac-bfb7-b633fb3ec2d2)

Attempted: media-player-info

Partial log (click to expand)
```
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/mkdir -p '/nix/store/04i7l9z70qlc4hczcfbv4garhd13601d-media-player-info-24/lib/udev/rules.d'
 /nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 40-usb-media-players.rules '/nix/store/04i7l9z70qlc4hczcfbv4garhd13601d-media-player-info-24/lib/udev/rules.d'
make[1]: Leaving directory '/build/media-player-info-24'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/04i7l9z70qlc4hczcfbv4garhd13601d-media-player-info-24
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/04i7l9z70qlc4hczcfbv4garhd13601d-media-player-info-24/lib
patching script interpreter paths in /nix/store/04i7l9z70qlc4hczcfbv4garhd13601d-media-player-info-24
checking for references to /build in /nix/store/04i7l9z70qlc4hczcfbv4garhd13601d-media-player-info-24...
/nix/store/04i7l9z70qlc4hczcfbv4garhd13601d-media-player-info-24
```
