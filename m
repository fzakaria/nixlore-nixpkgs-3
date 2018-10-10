From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: fetch from HTTPS instead of FTP; update meta
Date: Wed, 10 Oct 2018 02:01:58 +0000
Message-ID: <48137.c428412431@nixpkgs.nixlore.dev>
In-Reply-To: <48137@nixpkgs.nixlore.dev>
References: <48137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48137#issuecomment-428412431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48137&attempt_id=2492e6ea-05b9-4621-91c8-a53c50823ace)

Attempted: grub

Partial log (click to expand)
```
copying path '/nix/store/982nk0a8fcagwidl4y2d5cj0dcm1xd8d-libtool-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/rynqllcbcbnbls7qsbmf8gfqf5shln6g-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/775s79mrfir78c8rzlfvg2ickyf7sfsw-hook' from 'https://cache.nixos.org'...
building '/nix/store/bynl1zzpp3g29ls31gpfnwlavk82s8dq-grub-0.97-73.drv'...
unpacking sources
unpacking source archive /nix/store/51f2q2iqx39csvnib6y435f1g3a4w34w-grub-0.97.tar.gz
source root is grub-0.97
/nix/store/rynqllcbcbnbls7qsbmf8gfqf5shln6g-stdenv-linux/setup: line 916: /nix/store/3krhn1yx15f348mnfrbnklj43kp9813n-coreutils-8.30/bin/chmod: cannot execute binary file: Exec format error
builder for '/nix/store/bynl1zzpp3g29ls31gpfnwlavk82s8dq-grub-0.97-73.drv' failed with exit code 126
error: build of '/nix/store/bynl1zzpp3g29ls31gpfnwlavk82s8dq-grub-0.97-73.drv' failed
```
