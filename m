From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menu-cache: 1.0.2 -> 1.1.0
Date: Wed, 14 Feb 2018 02:51:18 +0000
Message-ID: <34895.c365479360@nixpkgs.nixlore.dev>
In-Reply-To: <34895@nixpkgs.nixlore.dev>
References: <34895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34895#issuecomment-365479360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34895&attempt_id=0f42e45d-d231-4c9c-b9bb-62d8402db44b)

Partial log (click to expand)
```
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   124    0   124    0     0    254      0 --:--:-- --:--:-- --:--:--   254
100   652  100   652    0     0    799      0 --:--:-- --:--:-- --:--:--   799
output path '/nix/store/q929h3v6p8s80n2v7cxm0lrd268n5cc5-menu-cache-1.1.0.tar.xz' has sha256 hash '1grhp5i29v1krrn1m36n68ls6vakvbw4x60im26b7h55rkvx61vs' when '1iry4zlpppww8qai2cw4zid4081hh7fz8nzsp5lqyffbkm2yn0pd' was expected
cannot build derivation '/nix/store/lm84vqp1czcsvaxlil26f5mlnqqfnx4x-menu-cache-1.1.0.drv': 1 dependencies couldn't be built
100  282k  100  282k    0     0   190k      0  0:00:01  0:00:01 --:--:--  484k
unpacking source archive /build/v0.8.1.tar.gz
cannot build derivation '/nix/store/9ycfnf7vyyxrndqpphmkw9r2raij9sqb-jgmenu-0.8.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9ycfnf7vyyxrndqpphmkw9r2raij9sqb-jgmenu-0.8.1.drv', '/nix/store/lm84vqp1czcsvaxlil26f5mlnqqfnx4x-menu-cache-1.1.0.drv' failed
```
