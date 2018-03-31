From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add missing include for gettimeofday, fix w/musl
Date: Sat, 31 Mar 2018 08:45:05 +0000
Message-ID: <38177.c377677469@nixpkgs.nixlore.dev>
In-Reply-To: <38177@nixpkgs.nixlore.dev>
References: <38177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38177#issuecomment-377677469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38177&attempt_id=8b6af2a5-8906-4b16-8ae5-35b7d7caa72a)

Attempted: sddm

Partial log (click to expand)
```
  CCLD     textiter
building of '/nix/store/q1a0r20gr5rfif2lf3dh6yfnih2ypyzy-gtk+3-3.22.29.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/3jmfab2pjx0wz8ggaa3h7vndq9fykjiq-qtbase-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bh0ba24wka61w1mv94dfawc7nrhmpc5d-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i57fmkbxh338c6qxhapsdy8x35d9wjan-qtsvg-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nn8x2apwqlbxqqr0wc4x4vrzv0pv4jnv-qttools-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j5ba5j0b600rk8jfcwcg1qhp3132rl8a-qtxmlpatterns-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h5m9awvfy7xq91bby2s72pbwaaa119v1-qtdeclarative-5.10.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/28y81xkhvchjv42dk40mgfhgzck2y0hr-sddm-0.17.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/28y81xkhvchjv42dk40mgfhgzck2y0hr-sddm-0.17.0.drv' failed
```
