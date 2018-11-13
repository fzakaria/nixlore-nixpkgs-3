From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twemoji-color-font: 1.4 -> 11.2.0
Date: Tue, 13 Nov 2018 14:17:38 +0000
Message-ID: <50305.c438281314@nixpkgs.nixlore.dev>
In-Reply-To: <50305@nixpkgs.nixlore.dev>
References: <50305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50305#issuecomment-438281314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50305&attempt_id=bce31a2a-7981-4086-8c1c-5d7ce12ca5e7)

Attempted: twemoji-color-font

Partial log (click to expand)
```
mkbitmap -g -s 1 -f 10 -o /dev/shm/1f469-1f3fb-200d-1f4bc.pgm /dev/shm/1f469-1f3fb-200d-1f4bc.bmp
rm /dev/shm/1f469-1f3fb-200d-1f4bc.bmp
potrace --flat -s --height 2048pt --width 2048pt -o build/svg-bw/1f469-1f3fb-200d-1f4bc.svg /dev/shm/1f469-1f3fb-200d-1f4bc.pgm
rm /dev/shm/1f469-1f3fb-200d-1f4bc.pgm
cp assets/twemoji-svg/1f33a.svg build/staging/1f33a.svg
inkscape -w 1000 -h 1000 -z -e /dev/shm/1f33a.png build/staging/1f33a.svg
Background RRGGBBAA: ffffff00
Area 0:0:36:36 exported to 1000 x 1000 pixels (2666.67 dpi)
building of '/nix/store/m7hs4xvmllhpvgx64r0sg2vpkwgq27ac-twemoji-color-font-11.2.0.drv' timed out after 3600 seconds
error: build of '/nix/store/m7hs4xvmllhpvgx64r0sg2vpkwgq27ac-twemoji-color-font-11.2.0.drv' failed
```
