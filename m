From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.5 -> 2.8.6
Date: Tue, 10 Apr 2018 23:57:51 +0000
Message-ID: <38709.c380283834@nixpkgs.nixlore.dev>
In-Reply-To: <38709@nixpkgs.nixlore.dev>
References: <38709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38709#issuecomment-380283834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38709&attempt_id=76768153-5431-4a33-9915-23a8652e7d74)

Attempted: libcouchbase

Partial log (click to expand)
```
cannot build derivation '/nix/store/x2kha0rh2fvdrr31bvw73ywh22ix6p4v-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mvv2qzfaqwqlml9z2nvmg2g65zfgqq6r-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/w34yqbfacnyh21hs91ivkqjrlj8cq4qs-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/841wgm94n4naw3hfla761ffdzp8nhmvr-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4mwaga1i7378w0mgvsrmw1f1jgjqm99h-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6197v4hdz2mcnzanmnahjl4mdn8jab8b-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gx1hd635q40rh6ljb9jpac8a3ml4vprf-libuv-1.19.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/847py89z78zi2s3csqx94z01n63d7hsx-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/wfgr3pc2vqwf9dz1p5ir93i6k30ad0sx-libcouchbase-2.8.6.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wfgr3pc2vqwf9dz1p5ir93i6k30ad0sx-libcouchbase-2.8.6.drv' failed
```
