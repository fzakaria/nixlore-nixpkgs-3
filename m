From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine update
Date: Thu, 04 Oct 2018 19:46:47 +0000
Message-ID: <47879.c427146197@nixpkgs.nixlore.dev>
In-Reply-To: <47879@nixpkgs.nixlore.dev>
References: <47879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47879#issuecomment-427146197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47879&attempt_id=fe841e91-6c92-4a7a-a32d-6365b5552020)

Attempted: wine, wineUnstable

Partial log (click to expand)
```
copying path '/nix/store/k4bz89zrgcdpc8h1xh9garkvn9m698di-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h7635d7khjmv8gv9v69mjpk8y1kcn8q1-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/4jgcnkwh32jj8kp828wd2hs6syspy8ml-mesa-noglu-18.2.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/47q4d6w68cplj9i5211c1mcg67f7qnjv-mesa-noglu-18.2.1-osmesa' from 'https://cache.nixos.org'...
copying path '/nix/store/jjjzgmbyq5an52whpn0ag4fhpxjc3nmz-libGL-1.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/phkjk0cd45qr9gw4429l1zqgpsgss0yn-cairo-1.15.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/778r56ixch5na0f92nw2amhdjq5fa162-glu-9.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/01bmv650qr0vbd8gsc893v4ijnlz5pn7-libGLU-combined' from 'https://cache.nixos.org'...
copying path '/nix/store/7cqywgbakw7g2ckfmhyw0m36acjfaqni-wine-3.0.2' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/6jqbd9702wv76xicp63ms4mz50m782cr-wine-3.17.drv', but I am a 'aarch64-linux'
```
