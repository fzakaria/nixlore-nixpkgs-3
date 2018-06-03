From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: build manual with docbook
Date: Sun, 03 Jun 2018 23:01:53 +0000
Message-ID: <41433.c394198786@nixpkgs.nixlore.dev>
In-Reply-To: <41433@nixpkgs.nixlore.dev>
References: <41433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41433#issuecomment-394198786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41433&attempt_id=23bc6f3a-a939-4b87-b04a-c4dce7293a01)

Attempted: ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/dzwjqazk48hv0gbhkyjy8w2rgj1mmb1m-readline-6.3p08.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xg7shp8k2wmapm7wfq42882rknl9i6dv-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/aj9kwp3g1fahsib1ln2pgh39371q9cd0-python-2.7.15.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/wri1i2kkmzd5mwbi60pgyk42r8m6zxr7-asciidoc-8.6.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mvfynh0109lnscqrv1m2808dk8pnhw5v-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/d2z84wd46xrvjhq3y3n5bvfc591gzvjz-libxml2-2.9.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jr81vhfz0ngz1ggr1ahwgkbnfaza61lr-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3dbjln0sf3sggm6x6p2g719gcrhdz04s-re2c-1.0.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rdlljjl2kzzmd3jxypn00a9524d9na8a-ninja-1.8.2.drv': 8 dependencies couldn't be built
error: build of '/nix/store/rdlljjl2kzzmd3jxypn00a9524d9na8a-ninja-1.8.2.drv' failed
```
