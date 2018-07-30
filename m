From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.381 -> 1.9.0.391
Date: Mon, 30 Jul 2018 23:40:38 +0000
Message-ID: <44240.c409046842@nixpkgs.nixlore.dev>
In-Reply-To: <44240@nixpkgs.nixlore.dev>
References: <44240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44240#issuecomment-409046842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44240&attempt_id=309b3bc3-ec8c-4b32-b3f7-feadb9e97cb5)

Attempted: clojure

Partial log (click to expand)
```
cannot build derivation '/nix/store/kj25md0z2hpbb75navbrr0c9p671ybch-dblatex-0.3.10.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/wh6jaqwsbpkxm547q02pzb8qybpfq6x4-gtk-doc-1.28.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/4swjjxbf4h8rmlvb8l1l2rsa6l0s6gc8-gdk-pixbuf-2.36.12.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/bafqanyws4gf4l6nvsix5aavbx1vrsh3-polkit-0.113.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/q0g0lvn3m2nh4rql1n68v9zab6w83ms9-gconf-3.2.6.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/6c3vfflkaawj6i89w03sglrlxh1hj3xs-gtk+-2.24.32.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/yg2vj6x1lgmkwvm424szghwm1jz8ai6c-gnome-vfs-2.24.4.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/sq5mhfblcp5f2vhbpwkja0q23xzj4cim-openjdk-8u181b13.drv': 33 dependencies couldn't be built
cannot build derivation '/nix/store/w1f445wivrr5dz4g5d6940h5pf17m848-clojure-1.9.0.391.drv': 6 dependencies couldn't be built
error: build of '/nix/store/w1f445wivrr5dz4g5d6940h5pf17m848-clojure-1.9.0.391.drv' failed
```
