From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-35 -> 7.0.8-2
Date: Sun, 24 Jun 2018 05:54:48 +0000
Message-ID: <42494.c399731637@nixpkgs.nixlore.dev>
In-Reply-To: <42494@nixpkgs.nixlore.dev>
References: <42494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42494#issuecomment-399731637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42494&attempt_id=0ddba505-99a3-416d-b6e1-786317f1cfa7)

Attempted: imagemagick7

Partial log (click to expand)
```
t7412-submodule-absorbgitdirs.sh ................... ok
t7413-submodule-is-active.sh ....................... ok
t7414-submodule-mistakes.sh ........................ ok
t7415-submodule-names.sh ........................... ok
building of '/nix/store/f9v8bp2qmb2r9qa5815q11qvyjf4bl8p-git-2.18.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/lh72ai0j4b8dz4q6dhx4qfn3ckz25j12-rustc-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lal94ivd5s1a8gxrli9b7zzii419v5y2-cargo-1.26.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f9674x218n2qsljql0p88dbslaxznxby-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w1l4na2jl1q42mb5kync3kyzmf2w2hz1-imagemagick-7.0.8-2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w1l4na2jl1q42mb5kync3kyzmf2w2hz1-imagemagick-7.0.8-2.drv' failed
```
