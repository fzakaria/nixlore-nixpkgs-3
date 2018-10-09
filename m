From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20180816 -> 20181007
Date: Tue, 09 Oct 2018 00:58:17 +0000
Message-ID: <48087.c428025006@nixpkgs.nixlore.dev>
In-Reply-To: <48087@nixpkgs.nixlore.dev>
References: <48087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48087#issuecomment-428025006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48087&attempt_id=e729b257-a7ff-441f-bfd5-a551d1776174)

Attempted: papirus-icon-theme

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/aa8wzaysawh2nprxms2iibwnnmvjama5-at-spi2-atk-2.26.2' from 'https://cache.nixos.org'...
copying path '/nix/store/apiiw0qz7jah9a102m85w43hraak4i4b-gtk+3-3.22.30' from 'https://cache.nixos.org'...
100   151    0   151    0     0    272      0 --:--:-- --:--:-- --:--:--   273
copying path '/nix/store/5qcz6pw7c6dq4n94clbnk44l0zmd0npp-gtk+3-3.22.30-dev' from 'https://cache.nixos.org'...
100 16.6M    0 16.6M    0     0  4239k      0 --:--:--  0:00:04 --:--:-- 5475k
unpacking source archive /private/tmp/nix-build-source.drv-0/20181007.tar.gz
fixed-output derivation produced path '/nix/store/narda1a4ivhw3v9c9dpkfg10nw88yzps-source' with sha256 hash '0ddy4srrixjw1nzdavrynsmkpm1jyrsq0pb05yaxq10yzk6gqxi3' instead of the expected hash '1hv526k0ykq2yj9f6bcl711sgdxwx5y0yqjf5acpvcmx9pm58vz5'
cannot build derivation '/nix/store/0syjmak683vhyjkh170x1z5kh57r5mwi-papirus-icon-theme-20181007.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0syjmak683vhyjkh170x1z5kh57r5mwi-papirus-icon-theme-20181007.drv' failed
```
