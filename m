From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-media-player: init at 2.14.1
Date: Sat, 04 Aug 2018 20:44:39 +0000
Message-ID: <43839.c410476495@nixpkgs.nixlore.dev>
In-Reply-To: <43839@nixpkgs.nixlore.dev>
References: <43839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43839#issuecomment-410476495
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43839&attempt_id=874a05bb-53ff-43c7-ad56-103a6bad3ffc)

Attempted: plex-media-player

Partial log (click to expand)
```
cannot build derivation '/nix/store/s7mrw4kyszbj5wjym0gy84qb1lzsdnf2-qtx11extras-5.9.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/isk6xg63arkjqnvlavpaf7yc0l5ff3f3-qtxmlpatterns-5.9.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x7z9rsliifaqllfa5g1bndiw2g08k9wf-qtdeclarative-5.9.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/m97c2yybdif3v1b0v3nz1d73w6vvwnrd-qtmultimedia-5.9.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n5bz9k8f5siypsy0m3m9z5pdids0wdb7-qtquickcontrols-5.9.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vyr8agyjcmbrxrzfkj09k1vvs3079xid-qtwebchannel-5.9.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/103ls9d8axm6klnj6gnpwcwm7b5hv6m2-qtlocation-5.9.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mp7wvjcxl1a5zjhm2parn8r3wb8a1bqk-qtwebengine-5.9.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/88dap1dhqisppgj0cxrlyk6dg3h1xz38-plex-media-player-2.14.1.880.drv': 4 dependencies couldn't be built
error: build of '/nix/store/88dap1dhqisppgj0cxrlyk6dg3h1xz38-plex-media-player-2.14.1.880.drv' failed
```
