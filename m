From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2018.02.28 -> 2018.10.17
Date: Mon, 22 Oct 2018 23:34:45 +0000
Message-ID: <48825.c432028481@nixpkgs.nixlore.dev>
In-Reply-To: <48825@nixpkgs.nixlore.dev>
References: <48825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48825#issuecomment-432028481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48825&attempt_id=1cc28144-d915-4529-bd0c-de7560edc33c)

Attempted: vlc

Partial log (click to expand)
```
copying path '/nix/store/i812ngm6ir7ngk2m952j0sansc4mkxyn-ffmpeg-3.4.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/2yc48ngrijmasgivdfqcvqxm65a0zdz1-qtbase-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rix1fi337qx4yrh0yvhka1slar4n441c-qtsvg-5.11.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/5w52rvcf11lfqfa9kiwpkm8arr7i4in5-qtx11extras-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/qvydz4cchzxgzznw68argq64kf1lvg20-ffmpeg-3.4.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g2myszr05ka24nvx3wfzy1165jrmakid-samba-4.7.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b1iz6iln0qgw79wrzl8mrah76ip7ij3a-qtsvg-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x4g5dz1cva1s25akdh1g2vvqsw6f0yxw-qtx11extras-5.11.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/wfcxz2vlxcagbzika0yr4hb0sadvkr11-vlc-3.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wfcxz2vlxcagbzika0yr4hb0sadvkr11-vlc-3.0.4.drv' failed
```
