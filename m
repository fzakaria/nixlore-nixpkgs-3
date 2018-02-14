From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menu-cache: 1.0.2 -> 1.1.0
Date: Wed, 14 Feb 2018 02:51:26 +0000
Message-ID: <34895.c365479385@nixpkgs.nixlore.dev>
In-Reply-To: <34895@nixpkgs.nixlore.dev>
References: <34895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34895#issuecomment-365479385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34895&attempt_id=0674d237-71ba-4daa-9e3e-2761c2f0f841)

Partial log (click to expand)
```
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   124    0   124    0     0    623      0 --:--:-- --:--:-- --:--:--   623
copying path '/nix/store/hz7y53f05bwfi061smi5694rbpswgd1w-librsvg-2.42.2-dev' from 'https://cache.nixos.org'...
100   652  100   652    0     0   1906      0 --:--:-- --:--:-- --:--:--  1906
output path '/nix/store/q929h3v6p8s80n2v7cxm0lrd268n5cc5-menu-cache-1.1.0.tar.xz' has sha256 hash '1grhp5i29v1krrn1m36n68ls6vakvbw4x60im26b7h55rkvx61vs' when '1iry4zlpppww8qai2cw4zid4081hh7fz8nzsp5lqyffbkm2yn0pd' was expected
cannot build derivation '/nix/store/xpdi25iz811nplfdwpfq2qwv9n2yyk3p-menu-cache-1.1.0.drv': 1 dependencies couldn't be built
100  282k  100  282k    0     0   443k      0 --:--:-- --:--:-- --:--:-- 4785k
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.8.1.tar.gz
cannot build derivation '/nix/store/1ii1iabr5ff8vnmfk84f7l43fbsvj3mx-jgmenu-0.8.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1ii1iabr5ff8vnmfk84f7l43fbsvj3mx-jgmenu-0.8.1.drv', '/nix/store/xpdi25iz811nplfdwpfq2qwv9n2yyk3p-menu-cache-1.1.0.drv' failed
```
