From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add support for libssh and speex
Date: Wed, 05 Sep 2018 01:24:55 +0000
Message-ID: <46078.c418568748@nixpkgs.nixlore.dev>
In-Reply-To: <46078@nixpkgs.nixlore.dev>
References: <46078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46078#issuecomment-418568748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46078&attempt_id=00ddfe7d-dad8-4ed0-99f3-512f059c0929)

Attempted: ffmpeg

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/nar/19zq0q2ba8953491fhsmyxpi41xy3dbnzfms84318fwm92xh0azc.nar.xz': Stream error in the HTTP/2 framing layer (92); retrying in 1024 ms
warning: unable to download 'https://cache.nixos.org/nar/1369fhfykrfqjnmlbz41n7ahk0hi7yy5alq1209r5wkazf95pl9f.nar.xz': Error in the HTTP2 framing layer (16); retrying in 2606 ms
error 9 while decompressing xz file
cannot build derivation '/nix/store/p33ab2i86ha4qjz9hhgkbwfhgapd53l4-graphviz-2.40.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/djagm9nq4canrfqlpkqkjnrsns3c5i0f-vala-0.40.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fh3gwip2illdqmhhhxckp0wmh01la34g-dconf-0.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wgavkfrb7zj0n39bdpbhksb1fg7bi4sr-libpulseaudio-12.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/d9w6159hsvfbbqs6f9295qjr833g5wkx-SDL2-2.0.8.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/f8pbkxb29fhg2g85cyps0xscnr4ixq47-ffmpeg-3.4.4.drv': 16 dependencies couldn't be built
error: build of '/nix/store/f8pbkxb29fhg2g85cyps0xscnr4ixq47-ffmpeg-3.4.4.drv' failed
```
