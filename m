From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocode: 2018-07-27 -> 2018-10-22
Date: Tue, 23 Oct 2018 10:07:47 +0000
Message-ID: <48832.c432184670@nixpkgs.nixlore.dev>
In-Reply-To: <48832@nixpkgs.nixlore.dev>
References: <48832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48832#issuecomment-432184670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48832&attempt_id=75309491-76fb-4383-9cbd-deb82a2e020a)

Attempted: ycmd, vimPlugins.youcompleteme

Partial log (click to expand)
```
t1010-mktree.sh .................................... ok
t1011-read-tree-sparse-checkout.sh ................. ok
t1012-read-tree-df.sh .............................. ok
building of '/nix/store/6kl1pd2wyngah7s4kvc9kf08pm4vyj6b-git-2.19.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ndiac27h0k88cb5f6ms1511dqqd9x8rs-rustc-1.29.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3vw7d8l20cjdvarfs38c4ky8l5zp72hg-cargo-1.29.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6rh2gvr66s1djlkd48klx8qqbahv6bcf-racerd-2017-09-15.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f6cppdplw2j9vny74b7gwarpf5gc900l-ycmd-2018-09-20.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cygak27ndq5zv4n25dpxkcnlyjnlbcsj-vimplugin-youcompleteme-2018-09-20.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cygak27ndq5zv4n25dpxkcnlyjnlbcsj-vimplugin-youcompleteme-2018-09-20.drv', '/nix/store/f6cppdplw2j9vny74b7gwarpf5gc900l-ycmd-2018-09-20.drv' failed
```
