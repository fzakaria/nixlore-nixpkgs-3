From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: 2.2.0 -> 2.3.2
Date: Sun, 05 Aug 2018 22:20:58 +0000
Message-ID: <44514.c410552765@nixpkgs.nixlore.dev>
In-Reply-To: <44514@nixpkgs.nixlore.dev>
References: <44514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44514#issuecomment-410552765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44514&attempt_id=dc3d6b7e-b5e3-4aad-9be4-41d4fc42ce5a)

Attempted: cantata

Partial log (click to expand)
```
cannot build derivation '/nix/store/pyk687ndfz5m7483n58wz1k1lsih0r21-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p7xi7nmizxak273gc03qlc7822f957aa-qtsvg-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1fdhzvm1188f2sckjhwwiw6kiwm3ppi7-qttools-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hp03vzqlrmav340l4bhw0a59cq40qvbq-qtx11extras-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hyw3awsisl0v50pr84f5hpy2f5dldzk9-qtxmlpatterns-5.11.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kvk249wsmallnsxxxmc4id9z47lrjmi1-qtdeclarative-5.11.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/i0s1i2dk4jcknwcj78pp7lw8sgdq295k-vlc-3.0.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/crgiwiaka5gslhdvjjc3f0ix1h4ngr9a-qtmultimedia-5.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l5154xclv0sk8dzaklpkx2gzpqcayzhq-cantata-2.3.2.drv': 6 dependencies couldn't be built
error: build of '/nix/store/l5154xclv0sk8dzaklpkx2gzpqcayzhq-cantata-2.3.2.drv' failed
```
