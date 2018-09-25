From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qboot: 20150603 -> 20170330, fix build
Date: Tue, 25 Sep 2018 20:28:34 +0000
Message-ID: <47364.c424489879@nixpkgs.nixlore.dev>
In-Reply-To: <47364@nixpkgs.nixlore.dev>
References: <47364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47364#issuecomment-424489879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47364&attempt_id=d28082d6-66ef-48b8-a947-29446b37e5b7)

Attempted: qboot

Partial log (click to expand)
```
copying path '/nix/store/8ynpiyjjkwr81f6qgkn0k0sk375hms2c-curl-7.61.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bb9pkri5j5vj4hhxvn2w8xrwpgw8vr8s-libssh2-1.8.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gqr2fmwh6dwsd6x9vgbpg198b1ry0jg7-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/0s6ssahw5igfzwm5xvp669agb975yn4y-nghttp2-1.32.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/919xbryjwccvhdw1rf7z44bzia42ymqp-gcc-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/377dz41jqqksp1k0hk91z2wwb0rnxdrv-curl-7.61.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/z8fnr48vw5k75001wnhnssvay9dsshsz-openssl-1.0.2p-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/w4z78cp8zg4lkb7gk2ny8vvxr87znnbm-openssl-1.0.2p-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ikz9cqqlfxmydw5xv618afvb53kv5pi1-curl-7.61.0-dev' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/ziyvp8f8f8jaclpr7p78fb4fg0s76isy-source.drv', but I am a 'aarch64-linux'
```
