From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 0.6.1 -> 1.0.0
Date: Tue, 24 Apr 2018 22:28:36 +0000
Message-ID: <39429.c384100041@nixpkgs.nixlore.dev>
In-Reply-To: <39429@nixpkgs.nixlore.dev>
References: <39429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39429#issuecomment-384100041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39429&attempt_id=041b4f89-9c1e-4fc9-a154-23cce96e7c72)

Attempted: libwebp

Partial log (click to expand)
```
cannot build derivation '/nix/store/4w6frv51k9z39mmfd6l0dz6wcy63pmir-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/jj3dv3qbr9b53dypwgw2hszqcj1dgx5a-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vwwg2vxbfzrlafw1n98015rgadb8dg21-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/d7ijs5kcrx20skw1s8b3bw091nmwk9h7-python-2.7.14.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/pi46npb38bjzl7kc7k4vmghipq113qkl-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hgscf1rgzz7apjybpsyg0bf26dx4s9vg-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9vbb0bzvbi44nfmgplsvg1iq9zv4r948-xmlto-0.0.28.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/rs80jbppimiqsdcryri1rsng83z0pwqf-giflib-5.1.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gi31ngxn6d170ihddl6jfzx9whn9fxvs-libwebp-1.0.0.drv': 6 dependencies couldn't be built
error: build of '/nix/store/gi31ngxn6d170ihddl6jfzx9whn9fxvs-libwebp-1.0.0.drv' failed
```
