From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Fri, 09 Mar 2018 17:29:22 +0000
Message-ID: <36598.c371883037@nixpkgs.nixlore.dev>
In-Reply-To: <36598@nixpkgs.nixlore.dev>
References: <36598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36598#issuecomment-371883037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36598&attempt_id=b75bd3c3-1033-41e9-b14d-df70021889ca)

Partial log (click to expand)
```
cannot build derivation '/nix/store/7id2pfxz45zkhnv3rmm7skp2p8gwkb1x-xmlto-0.0.28.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qpggn42zmzqxs9dihb6klxmad50srv6m-giflib-5.1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hwn8ccz9pvfgna8b0y76yw87za4gh8lb-libX11-1.6.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sbalxsd3d6gn29lwsa34acnx64qzjkbf-libXext-1.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gvcb4wz83fp9z16kmc3rmfjnrnx9nxwx-libXrender-0.9.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kl8g2z1i0gmg3mv6anri6gs14jgl1rik-libXt-1.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m8s92f64yjdzk6wm2pla057ql4fx8gqw-libXft-2.3.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3r56g1gjzyjrnp5hy0g8a7dx04dmh6kn-xlibs-wrapper.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/i71j13rg1bazgm4zj6vp131g4n310svg-imlib2-1.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/i71j13rg1bazgm4zj6vp131g4n310svg-imlib2-1.5.0.drv' failed
```
