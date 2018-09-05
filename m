From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add support for libssh and speex
Date: Wed, 05 Sep 2018 14:40:21 +0000
Message-ID: <46078.c418756088@nixpkgs.nixlore.dev>
In-Reply-To: <46078@nixpkgs.nixlore.dev>
References: <46078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46078#issuecomment-418756088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46078&attempt_id=617f1be8-1315-4dd2-a7af-fdf30de2f297)

Attempted: ffmpeg

Partial log (click to expand)
```
copying path '/nix/store/r1ng1gnif0fshhgbnf7ynkwgq7pa65xf-x265-2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/pkdnin7xsqvzc86009x4kwz6p53jm6l3-gnutls-3.5.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/69mgl6yxr6hdindfpaj0ak7z6ndclzlx-xproto-7.0.31' from 'https://cache.nixos.org'...
copying path '/nix/store/m6k3afjligiw2my4gg7f9iifyzzxb4q4-xvidcore-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/yj25298libkh2ljylswiy9zvdi3s01z5-libX11-1.6.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rkyz9giaxxl7bg74a9f45539ih09cbka-yasm-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1z4vn9p9m4znixm2ig3as308mah9zszd-SDL2-2.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b02wqj15pri4i6mz14abwlsr9zfpxm8g-libvdpau-1.1.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/gdvl58lv8wx3adgywbr4glyb1sn4by9z-ffmpeg-3.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gdvl58lv8wx3adgywbr4glyb1sn4by9z-ffmpeg-3.4.4.drv' failed
```
