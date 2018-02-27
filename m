From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: 2.8 -> 2.9
Date: Tue, 27 Feb 2018 11:32:17 +0000
Message-ID: <35756.c368844770@nixpkgs.nixlore.dev>
In-Reply-To: <35756@nixpkgs.nixlore.dev>
References: <35756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35756#issuecomment-368844770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35756&attempt_id=d6e66225-cd17-4ed3-93fa-5a6cb552c3d5)

Partial log (click to expand)
```
cannot build derivation '/nix/store/g0mydj4labzqmsip7wqq0l75ps5d07xx-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jx0wqwp89a8l00906v7rhlrza7a7qs8w-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jky4dlpqddikzcfxp19x1yd7zl010vv1-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ngmvds8milm1i3g8q5kz4s09d1s302nk-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nfslzir24y0q89s2drxaf5ln6bsxlqnd-libtiff-4.0.9.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/j9j3234v29d97zhzpna4359acz1xvxx4-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ski622xgn2n80ff47hc66ksi4kzj8ckf-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/bwbp70a7hndbjm9kn3icn7z5s9lg3f9d-lcms2-2.9.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kwamqbr39k0pr0v519m1xx87vpnz11k8-lcms2-2.9.drv': 6 dependencies couldn't be built
error: build of '/nix/store/kwamqbr39k0pr0v519m1xx87vpnz11k8-lcms2-2.9.drv' failed
```
