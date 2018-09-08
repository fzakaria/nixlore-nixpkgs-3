From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Adds patch for missing synctex header. (Fixes zathura build)
Date: Sat, 08 Sep 2018 22:59:24 +0000
Message-ID: <46376.c419678378@nixpkgs.nixlore.dev>
In-Reply-To: <46376@nixpkgs.nixlore.dev>
References: <46376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46376#issuecomment-419678378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46376&attempt_id=20b78438-f693-4d7b-a707-fd6f50a8064f)

Attempted: zathura

Partial log (click to expand)
```
  CCLD     action-namespace
building of '/nix/store/1phfr6sy8kkwfi3ag4n84rcm6m51xacj-gtk+3-3.22.30.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hzfcjr65zc8cx6nal9ggrm2d8lspg0ny-appstream-glib-0.7.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7lj5z94qdgfcdrzsv696psir41j49k1i-girara-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1ls0rhj23mjh0gsd6gy291nmb6fkr0ff-zathura-core-0.4.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0bgd2swbc722pggb4xwdkjcpg9g2d17a-zathura-djvu-0.2.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rgr72fl7ysnn54kvyhg6f8bp8v5iln27-zathura-pdf-mupdf-0.3.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/23424sic3g3n477ir7qwrwfkdlfb2xcv-zathura-ps-0.2.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gjxyz78v82w93dbvp4y9p5iqdiijh580-zathura-with-plugins-0.4.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/gjxyz78v82w93dbvp4y9p5iqdiijh580-zathura-with-plugins-0.4.0.drv' failed
```
