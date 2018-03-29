From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon: 4.9.1 -> 4.10.0
Date: Thu, 29 Mar 2018 22:21:05 +0000
Message-ID: <38063.c377390239@nixpkgs.nixlore.dev>
In-Reply-To: <38063@nixpkgs.nixlore.dev>
References: <38063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38063#issuecomment-377390239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38063&attempt_id=2fc9c64b-5f1f-4387-b507-fe69b40fe0ed)

Attempted: libsForQt5.phonon

Partial log (click to expand)
```
cannot build derivation '/nix/store/2r92rl114mpx2cwcpjphvx3d4vv36y6b-at-spi2-atk-2.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dh3x5ya059a03fjyc1qijwgp5bsi1c4a-graphviz-2.40.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/99rw5b979vj79mfpvnvi6arv5w8f35k3-gtk+3-3.22.29.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/1fw6apsy8z38s3ryvyb15lb8rjg4adhg-vala-0.40.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2kzdj7svhi1mpzvi8l7ak9yzplpk9jd6-dconf-0.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2zj2jz8fxbv9f06b80galjzd2i2r49hi-qtbase-5.10.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xx4d287dmqafjwzyl138g21s93spch1w-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3h2fnxiv1x78cdp9bqbiyra602s5w0xp-qttools-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gzfd7pmyh70wx7s1b6cx45q97ydcya4k-phonon-qt5-4.10.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gzfd7pmyh70wx7s1b6cx45q97ydcya4k-phonon-qt5-4.10.0.drv' failed
```
