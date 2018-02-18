From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.1 -> 2.16.2
Date: Sun, 18 Feb 2018 21:58:37 +0000
Message-ID: <35147.c366551621@nixpkgs.nixlore.dev>
In-Reply-To: <35147@nixpkgs.nixlore.dev>
References: <35147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35147#issuecomment-366551621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35147&attempt_id=1d3d6c13-20e6-452f-89ca-3834480d70be)

Partial log (click to expand)
```
cannot build derivation '/nix/store/d0frcwv52h5qyjzxl1mm7251j2xggccd-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/h5pnnclin17bn72yrsbgc8d90i58bgck-python-2.7.14.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/3pirdlqwxnf7ryz1mmk03afzqjay989k-asciidoc-8.6.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mizwx5k0hhac8h4z25pc62jfyyn3bh7d-libxml2-2.9.7.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vff5c6i9mcqa86039zs99ss52spwzlq4-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/fixjmf0hgwrzq3q6zpfv2bnnmb0hpcf8-xmlto-0.0.28.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/d3l37sqlpimd9i8jrwdfsmj140lacd0i-opensp-1.5.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8gbls3qdpfx7df5mnkyxjprd08r4r4ly-docbook2X-0.8.8.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/1a1rqh2mdcwrhhrnakjaxjis8qfwp217-git-2.16.2.drv': 25 dependencies couldn't be built
error: build of '/nix/store/1a1rqh2mdcwrhhrnakjaxjis8qfwp217-git-2.16.2.drv' failed
```
