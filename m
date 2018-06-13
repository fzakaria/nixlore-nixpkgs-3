From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: fix build with CMake 3.11
Date: Wed, 13 Jun 2018 21:25:55 +0000
Message-ID: <41944.c397092250@nixpkgs.nixlore.dev>
In-Reply-To: <41944@nixpkgs.nixlore.dev>
References: <41944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41944#issuecomment-397092250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41944&attempt_id=78e4a0d2-8a3f-455f-81da-e223f18ce549)

Attempted: ktorrent

Partial log (click to expand)
```
copying path '/nix/store/2ci6l9gqk7bgbg74602zhs1rp2n88wv5-kross-5.46.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/gx30vi2ya614vb58bf9g00423l7q9gj1-kcmutils-5.46.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/zhcwks9sg5fzz8nq3y77d7dcqp8g2b7x-kdeclarative-5.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/5pa2akdh768js4582mx8p1c17axqcflw-knotifyconfig-5.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aa8dpyjc6cihvq9w124xcwpksh2whac2-kparts-5.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qpk28pcisv4xzbawdckaqz36vjdfhg25-kcmutils-5.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yg4gyqqi12csr8gzfxspa0292bl57lww-kross-5.46.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/74ygmiinigwn62am6lksajfydsjcn95g-libktorrent-2.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/zfwknxnjaih24jfbmm8xx7h2x5zr9ng0-ktorrent-5.1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zfwknxnjaih24jfbmm8xx7h2x5zr9ng0-ktorrent-5.1.0.drv' failed
```
