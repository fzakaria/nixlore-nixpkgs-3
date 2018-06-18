From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup: fix nautilus extension breaking nautilus
Date: Mon, 18 Jun 2018 21:15:08 +0000
Message-ID: <42177.c398198160@nixpkgs.nixlore.dev>
In-Reply-To: <42177@nixpkgs.nixlore.dev>
References: <42177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42177#issuecomment-398198160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42177&attempt_id=c9646ff6-7f55-4d6b-a84c-aa6391d84ae2)

Attempted: deja-dup

Partial log (click to expand)
```
[1712/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/UIProcess/Downloads/DownloadProxy.cpp.o
[1713/2152] Building CXX object Source/WebKit/CMakeFiles/WebKit.dir/NetworkProcess/Downloads/Download.cpp.o
building of '/nix/store/8xrc3gig87ivcjcnmlv9ks6pjavk0k2m-webkitgtk-2.20.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/0v8nyg22k1iqjg717s34nw7pkssn6m9j-gnome-online-accounts-3.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gf8595gkjsd87q39169fzma99wjzcinf-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8mx72jm5zvcxy0h90wyxi17fixapsv3x-evolution-data-server-3.28.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hm3lj33cjlhm9ggbfy5m65bsrjiky345-tracker-miners-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lclsp858v352vgjdyh73mr8gnvgn9j13-nautilus-3.28.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y7nk1v9429h1cbb8yrk9kqv5b2a6rdh5-deja-dup-38.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/y7nk1v9429h1cbb8yrk9kqv5b2a6rdh5-deja-dup-38.0.drv' failed
```
