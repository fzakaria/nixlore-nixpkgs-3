From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liferea: 1.12.1 -> 1.12.2
Date: Thu, 15 Mar 2018 03:24:24 +0000
Message-ID: <37059.c373248716@nixpkgs.nixlore.dev>
In-Reply-To: <37059@nixpkgs.nixlore.dev>
References: <37059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37059#issuecomment-373248716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37059&attempt_id=c1e68226-3b7a-4dbf-bfcb-0191c3216392)

Attempted: liferea

Partial log (click to expand)
```
make[1]: *** [Makefile:16339: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-network-manager-1.10.4.drv-0/NetworkManager-1.10.4'
make: *** [Makefile:6746: all] Error 2
builder for ‘/nix/store/70mgfhdr14hr2q5bxbh2j279kg8l58v8-network-manager-1.10.4.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/ap2b0lmwfy372as9nmcr32npsv7pkj44-libproxy-0.4.15.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/swn36hyn180rfm1yr91dislabfpbd04i-glib-networking-2.54.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xiv453kskybfcr8bz93lvrynz4xf53v7-geoclue-2.4.7.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/m90n68b7n917blqb2p4qrkxdrmvyilcv-webkitgtk-2.18.6.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5p8sqdcw21cj6h3gz81lfnianljyhkk0-liferea-1.12.2.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/5p8sqdcw21cj6h3gz81lfnianljyhkk0-liferea-1.12.2.drv’ failed
```
