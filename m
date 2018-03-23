From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Fri, 23 Mar 2018 09:50:18 +0000
Message-ID: <37668.c375598556@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375598556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=174e1725-20cb-4770-864a-2969c87a04a3)

Attempted: ffmpeg

Partial log (click to expand)
```
cannot build derivation '/nix/store/x2h0plda739v9jsiiqs7li0y89hk8z44-audiofile-0.3.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/j6yb69lqr070h5265xx56gijmxbkm1dm-harfbuzz-1.7.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1c4gyyxbsziq22lqv3wlb2hvjn2sd99a-mesa-8.0.5.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/inp3qr6r8aig3ayb5xyfdv2z4065i48y-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/jkv24r0p6qn4ijxm907aq76k7bn4xr4j-apple-framework-CoreMedia.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/1f73674a0sczxygn434c38x20zdi109x-libass-0.14.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/3jkyml5bbm64v9bqgd2nlphymc72mlgd-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/m1qqvma722rsa9qw8nmlvxxfwc5pmdnz-SDL2-2.0.8.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/jj1my8yl71d2z6224qh3rds9klzwwlad-ffmpeg-3.4.2.drv': 27 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jj1my8yl71d2z6224qh3rds9klzwwlad-ffmpeg-3.4.2.drv' failed
```
