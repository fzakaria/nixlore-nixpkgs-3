From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Fri, 13 Apr 2018 03:55:18 +0000
Message-ID: <38886.c381014460@nixpkgs.nixlore.dev>
In-Reply-To: <38886@nixpkgs.nixlore.dev>
References: <38886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38886#issuecomment-381014460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38886&attempt_id=4e8fd3ed-a367-4f7b-8b45-a1e0a04bf125)

Attempted: freerdp

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
100   126    0   126    0     0   1235      0 --:--:-- --:--:-- --:--:--  1235
copying path '/nix/store/j8wyhwi347990b3rcd5mf0iqr1ng6jd1-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/7vqlf4iwmb1s24zyx1nfzyhi3qh0gpmw-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9vknvj1gnbd2mbci7sw07cy1lgyxxy02-stdenv-linux' from 'https://cache.nixos.org'...
100 6413k    0 6413k    0     0  7653k      0 --:--:-- --:--:-- --:--:-- 7653k
unpacking source archive /build/2.0.0-rc2.tar.gz
fixed-output derivation produced path '/nix/store/4200i7hxjb7m8hqpvj6l8vlk2bm9znx9-source' with sha256 hash '01cm9g4xqihnnc5d2w1zs8gabkv59p7fyjwi1cwpzv6s198xwbfs' instead of the expected hash '0330f5bxbsg3g3bxvmi1kcf9cs28i091l3ql46aqmb7xjdw3yhav'
cannot build derivation '/nix/store/7ck9ppy19fb33qmpgg2f8ia1p8r3id9q-freerdp-2.0.0-rc2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7ck9ppy19fb33qmpgg2f8ia1p8r3id9q-freerdp-2.0.0-rc2.drv' failed
```
