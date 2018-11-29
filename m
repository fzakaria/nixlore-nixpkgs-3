From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 05:33:25 +0000
Message-ID: <51180.c442712127@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442712127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=2cc7806f-98c9-43d7-bf23-fb8bbe746ebd)

Attempted: cups, luaPackages.luasocket, xorg.libX11, xorg.libXv

The following builds were skipped because they don't evaluate on x86_64-darwin: ssmtp

Partial log (click to expand)
```
cannot build derivation '/nix/store/mxqx45mdh5f5i9d0f0p6sba5f9k9pmfm-apple-framework-Accelerate.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h3hz5c1h4g7vqg185lg8p8zh417j5jix-apple-framework-ServiceManagement.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/25m5jpq4yjfkpvvgca2w39169341kci2-apple-framework-SystemConfiguration.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ps3b32yjyr12hj37y8i1s3wc95czb1mk-apple-framework-CoreGraphics.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/myf11r2g4cad69xfbcjyj1njbx8psars-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/41hfsa1i44d0sfxfbpd6m782qb5ci9fl-apple-framework-CoreText.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zyk04vi0q54jp54d2b2ar48qhv1swfxs-apple-framework-ImageIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/r7f5n1zj7v63jcykgdsiiarrha8q64jp-apple-framework-ApplicationServices.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2a6jxgqvk73r1wimlmzlrgymsbkacd9d-cups-2.2.6.drv': 12 dependencies couldn't be built
error: build of '/nix/store/2a6jxgqvk73r1wimlmzlrgymsbkacd9d-cups-2.2.6.drv', '/nix/store/8q4lk09b4rsam0h3di050fjwr948pjh5-libX11-1.6.7.drv', '/nix/store/dm8xyzvl20lj20dsndz9rpzgg2k809av-lua5.2-socket-3.0-rc1.drv', '/nix/store/hr799mdrw4hbyfnsnaaxpf9izqcfb3k5-libXv-1.0.11.drv' failed
```
