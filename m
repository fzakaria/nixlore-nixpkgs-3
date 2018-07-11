From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Wed, 11 Jul 2018 18:32:30 +0000
Message-ID: <43352.c404268016@nixpkgs.nixlore.dev>
In-Reply-To: <43352@nixpkgs.nixlore.dev>
References: <43352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43352#issuecomment-404268016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43352&attempt_id=92a9567f-320f-4b4a-82a6-cd934478771d)

Attempted: e2fsprogs

Partial log (click to expand)
```
cannot build derivation '/nix/store/14hc2if0zm6al90wkcbpdrljyfb80jgw-python2.7-setuptools-39.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/di9g0wzrbf7wpw850rk789cnbhdq1kq9-linux-pam-1.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rmf5dl20a8v7kics2lnn1rakzfdpvc1p-perl-libwww-perl-6.34.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/wkn6sb9ggr808vmh91ryi4grrb4f78q5-perl-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xzpyjkqg93v5m8p61kdncl2z71wfbs56-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ah9lxaspzpdsxhj5ydch0whqqfz28xd1-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/yvwpqgazpgqbdc8ddasr8b2dz92j76qz-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/j3vnnbrc74vill0r6wddvfz7sd1p5rk1-util-linux-2.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/41p1yvxm3z3vhdw581v8sgnzgcc8gf4k-e2fsprogs-1.44.3.drv': 7 dependencies couldn't be built
error: build of '/nix/store/41p1yvxm3z3vhdw581v8sgnzgcc8gf4k-e2fsprogs-1.44.3.drv' failed
```
