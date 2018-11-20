From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 15:32:57 +0000
Message-ID: <50810.c440315320@nixpkgs.nixlore.dev>
In-Reply-To: <50810@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#issuecomment-440315320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50810&attempt_id=e6637dbd-a15a-47da-a159-ab621885f22b)

Attempted: termonad

Partial log (click to expand)
```
#if ENABLE_OVERLOADING
building of '/nix/store/6wzk2y72v9d0j99ci9jp5ps4ddl52sjs-gi-gio-2.0.18.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/wq5x9y28b1vzymphld1mc0y498f7a71i-gi-gdkpixbuf-2.0.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hjqf94my09g4yx97lmkhdn8fb497md2m-gi-gdk-3.0.16.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y7hcj6jnsvkvsk3vv9v52x5akyw1g675-gi-gtk-3.0.26.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gq3gbf3y52azd07sd7y8d7ni3kw08aly-gi-vte-2.91.19.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cbjc9s7rhh6cymhjshxr2ypx0cqk6p97-termonad-1.0.0.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/iy5qp3b8qxx230i2azs5dj05fiwpsjs2-ghc-8.4.4-with-packages.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/csh9dw7hlfkznffhzyfwm52jb4p2l9d9-termonad-with-packages-8.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/csh9dw7hlfkznffhzyfwm52jb4p2l9d9-termonad-with-packages-8.4.4.drv' failed
```
