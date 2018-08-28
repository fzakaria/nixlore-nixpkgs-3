From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: 6_x -> 8_x
Date: Tue, 28 Aug 2018 11:17:05 +0000
Message-ID: <45700.c416547439@nixpkgs.nixlore.dev>
In-Reply-To: <45700@nixpkgs.nixlore.dev>
References: <45700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45700#issuecomment-416547439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45700&attempt_id=bef3ce99-56db-4347-b0fa-f0fa313e4a6f)

Attempted: altcoins.parity-ui, azure-cli, create-cycle-app, emojione, fast-cli, imapnotify, lessc, meguca, npm2nix, python36Packages.jupyterhub, python36Packages.jupyterhub-ldapauthenticator, python36Packages.oauthenticator, quassel-webserver, shout, sloc, statsd, styx, triton, twemoji-color-font, twitterBootstrap, uchiwa, wring

The following builds were skipped because they don't evaluate on x86_64-linux: crashplansb

Partial log (click to expand)
```
convert /dev/shm/1f9d5-1f3fe.png -gravity center -extent 1066x1066 /dev/shm/1f9d5-1f3fe.bmp
rm /dev/shm/1f9d5-1f3fe.png
mkbitmap -g -s 1 -f 10 -o /dev/shm/1f9d5-1f3fe.pgm /dev/shm/1f9d5-1f3fe.bmp
rm /dev/shm/1f9d5-1f3fe.bmp
potrace --flat -s --height 2048pt --width 2048pt -o build/svg-bw/1f9d5-1f3fe.svg /dev/shm/1f9d5-1f3fe.pgm
rm /dev/shm/1f9d5-1f3fe.pgm
cp assets/twemoji-svg/1f986.svg build/staging/1f986.svg
inkscape -w 1000 -h 1000 -z -e /dev/shm/1f986.png build/staging/1f986.svg
building of '/nix/store/cw3n756lcv9wm7aizdgm1ya161cicnmh-twemoji-color-font-1.4.drv' timed out after 3600 seconds
error: build of '/nix/store/cw3n756lcv9wm7aizdgm1ya161cicnmh-twemoji-color-font-1.4.drv', '/nix/store/db0sig0sja0hp6pyh0sxcv7fb804jq6y-twitter-bootstrap-2.3.2.drv', '/nix/store/vk6a7c056xip1fycsqya71xi6mdd6086-emojione-1.3.drv' failed
```
