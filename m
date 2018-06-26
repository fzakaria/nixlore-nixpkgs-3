From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Tue, 26 Jun 2018 11:29:32 +0000
Message-ID: <42586.c400274305@nixpkgs.nixlore.dev>
In-Reply-To: <42586@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#issuecomment-400274305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42586&attempt_id=d87fc046-8a88-4540-afc6-ea9e059895f3)

Attempted: libsForQt5.phonon-backend-vlc, minitube

Partial log (click to expand)
```
copying path '/nix/store/6chz9afwf66zybyczz7brn1iy9sx0g1y-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/6sc8isiky8jjf92xhimg1lxkazw6zhf4-qtsvg-5.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jymlfasfc3hw77c8w5nwrsga67dy3nmq-qttools-5.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zax3vyi4d0ay7sn5gxr0f46blf073ccr-qtx11extras-5.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0wvm1dp8wxjgk87871mbb1f6jwv1r42a-qtxmlpatterns-5.11.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/r2x9vpbk9xkvsjhx1n02ggnm04215qv4-vlc-3.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mlzjr7rnsjdsgpcgiagwvn0hhgslgw18-phonon-backend-vlc-qt5-0.10.1.drv': 1 dependencies couldn't be built
copying path '/nix/store/rjmm769f84n236pzgp8pgdqhscyjnsns-qtdeclarative-5.11.0-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/krph681cwzh7vcanywn5zk05ai8qf0gb-minitube-2.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/krph681cwzh7vcanywn5zk05ai8qf0gb-minitube-2.9.drv', '/nix/store/mlzjr7rnsjdsgpcgiagwvn0hhgslgw18-phonon-backend-vlc-qt5-0.10.1.drv' failed
```
