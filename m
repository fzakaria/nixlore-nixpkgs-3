From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sat, 03 Feb 2018 17:57:29 +0000
Message-ID: <34526.c362839993@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362839993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34526&attempt_id=d6444ed4-cf0a-48d0-84b2-e3e9f25452c0)

Partial log (click to expand)
```
copying path '/nix/store/868calwv6klw7sk1v7awj6v5vw85zkny-breeze-qt5-5.11.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/j6g2s4kylb4chzrqrfyfdi8wsy0vvk9h-kactivities-5.42.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0vhs2fyjw9xyailfzwagm66cg5y8k8ks-kdeclarative-5.42.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l0ywx0pncw63z5905lrbf2ybik4k64wp-knewstuff-5.42.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7phdg1mbrlhihf4azmviwdsi4lb10ip1-plasma-framework-5.42.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wh1kxkx3kfmn6m3iafqr4vspszr876l8-kcmutils-5.42.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7b40n5dxmwj7dn5qi244mqqlbznd8r15-frameworkintegration-5.42.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yqvgh6z1k8k3y753gchr5n9xdhg1mkz5-breeze-qt5-5.11.5-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/38bh8jv3lzgxxyvq2nyhpmhg23jrm1mb-plasma-integration-5.11.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/38bh8jv3lzgxxyvq2nyhpmhg23jrm1mb-plasma-integration-5.11.5.drv' failed
```
