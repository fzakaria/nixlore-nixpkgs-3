From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Assorted darwin/macOS fixes
Date: Fri, 17 Aug 2018 05:40:47 +0000
Message-ID: <45183.c413763204@nixpkgs.nixlore.dev>
In-Reply-To: <45183@nixpkgs.nixlore.dev>
References: <45183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45183#issuecomment-413763204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45183&attempt_id=95311828-e360-4f52-8d3b-325c2995eda9)

Attempted: chuck, doomseeker, libglvnd, nodejs, v8, wireshark

Partial log (click to expand)
```
cannot build derivation '/nix/store/g6wksp4rnlfmmxbk0mfn7mva900rsw6k-qttools-5.9.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/na89z15650x4iz8sdi2pgl8n80m12gcg-qtxmlpatterns-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5vx7n6jznq4cp6qlmbk14rsj6m8773r0-qtxmlpatterns-5.9.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hmvcpqzmwawi27lc29616hwzsjzrh8d1-qtdeclarative-5.11.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3xj6skrw25803c4liybzw41xjn0jzx4p-qtdeclarative-5.9.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/5g5b3azmig0irwa321zhri5xc7s2kpzd-qtmultimedia-5.11.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/ac96nyabqx8qra1byk8q20399492ap9f-qtmultimedia-5.9.3.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/mph5hdb0gvcbhlmjhgb1f4vnsdiqfm0y-doomseeker-2018-03-05.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gc1zd13652dr3dybbrkma03bz77pccmb-wireshark-qt-2.6.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/gc1zd13652dr3dybbrkma03bz77pccmb-wireshark-qt-2.6.2.drv', '/nix/store/mph5hdb0gvcbhlmjhgb1f4vnsdiqfm0y-doomseeker-2018-03-05.drv' failed
```
