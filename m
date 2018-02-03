From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 20:33:08 +0000
Message-ID: <33069.c362851980@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362851980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33069&attempt_id=ae31c68e-7c44-4ae1-9d3e-009dbefa3495)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/iy8qq9y5shs7gnmyw1k9ia15jighag3x-aeson-1.2.3.0
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/10nmnly3n0xq9jjh6y899r7v62naxn0f-aeson-1.2.3.0-doc
cannot build derivation '/nix/store/yf8vmbxsqvq8d1r8kh77lylm15whzn5f-idris-1.2.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7h423jq9nivjl9zarv5fpzc82jp5i9yq-idris-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8jk0fhzjv7rxv41qvclq70rqvyd0i3hg-prelude-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c4ibh1g19di1myyvnmx3sbq0xspxfp3g-base-1.2.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vcbpbw968r9ad3rm4wyh0pix75ffwk5g-effects-1.2.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nclf56w330vg70rvqpb0cfvycmda5hzp-lightyear-2017-09-10.drv': 4 dependencies couldn't be built
error: build of '/nix/store/nclf56w330vg70rvqpb0cfvycmda5hzp-lightyear-2017-09-10.drv' failed
```
