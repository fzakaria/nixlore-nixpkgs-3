From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 18:46:55 +0000
Message-ID: <41175.c392585622@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392585622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41175&attempt_id=3e062ec6-3011-42b9-8b89-78d0364c154d)

Attempted: wireshark-qt, wireshark-gtk

Partial log (click to expand)
```
building of '/nix/store/598rskk4qz2m0vf0hb6wrg76k4qbzb82-qtbase-5.10.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bifwspn44j53k8xhd2v2pvlzld61bwmr-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6dp5gzza79lqmyq0386l9rcl5dvl6qcc-qtmacextras-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3gwa27rlblgcgi3hnr3pnyfhli298pv3-qtsvg-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bj41m6v68jyx292arkzhppfmchabpsyi-qttools-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5cxccnvv7ap3sg1cj1vai53csssr21wr-qtxmlpatterns-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xsc6fwiil8f46lcmija3l17a6181giay-qtdeclarative-5.10.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pbhy95fs3mnhw75pxmnq32ppw2557xki-qtmultimedia-5.10.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/1b22m22xfdwravknl4zsv41ayg9d00p4-wireshark-qt-2.4.7.drv': 5 dependencies couldn't be built
error: build of '/nix/store/1b22m22xfdwravknl4zsv41ayg9d00p4-wireshark-qt-2.4.7.drv', '/nix/store/5qrw76aqngp31lxma7rr6201zc8c8lbq-wireshark-gtk-2.4.7.drv' failed
```
