From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig: fix cross compilation
Date: Wed, 28 Nov 2018 10:39:56 +0000
Message-ID: <51172.c442401210@nixpkgs.nixlore.dev>
In-Reply-To: <51172@nixpkgs.nixlore.dev>
References: <51172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51172#issuecomment-442401210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51172&attempt_id=12e7bbb4-de82-4a8b-9c9b-a98efcf00ca8)

Attempted: pkgsCross.aarch64-multiplatform.buildPackages.swig

Partial log (click to expand)
```
cannot build derivation '/nix/store/682jwnjr1vyz5hiaiwsd7rivwnwy956w-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/iwnlgfwmcwzrjx2jjyvndq8p6vl2hyx2-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9zg31vz0gkwr1nmsmllagvbvgq200qml-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hswlkl5q9wbad8fysphvn0qn9yd182fx-bison-3.2.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/hli2hnixrykq9hb5ira6gi0a3znd6hna-perl5.28.0-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8jc1pgl9fj2bivzf2hpjqgr4mpy5w1xw-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/93yi4h6bj9zq6pkg45dfh5s8glj47k95-help2man-1.47.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/694llhzxb6vgzrh93p97q60g3ng8dpvs-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/18pslgc3jhpwi98skk7skxq00gfn5f0j-swig-3.0.12.drv': 7 dependencies couldn't be built
error: build of '/nix/store/18pslgc3jhpwi98skk7skxq00gfn5f0j-swig-3.0.12.drv' failed
```
