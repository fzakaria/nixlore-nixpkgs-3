From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: 1.19 -> 1.20
Date: Tue, 27 Feb 2018 16:13:56 +0000
Message-ID: <35879.c368932788@nixpkgs.nixlore.dev>
In-Reply-To: <35879@nixpkgs.nixlore.dev>
References: <35879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35879#issuecomment-368932788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35879&attempt_id=59660230-bfbc-4d74-a40f-4ee7ac458ef2)

Partial log (click to expand)
```
cannot build derivation '/nix/store/qxz0m8h1vxqzzmsgjml06lpfqw3s3b9z-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k5wkycny0wy7b5b4kj4gc99rjxs23997-openssl-1.0.2n.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yb6v3m321gpcwbs149ppfcrvvhdk59py-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dp93kdrmpc0nsz75z08hfhr39ks39x5a-texinfo-6.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0jjhpnjxjmjqljr3bwkqb6qci0cbaa6y-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n0lhl0kl4i3l9smsd112gx99s89myz6j-nghttp2-1.24.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xl2jdwickcy5qxb2n3q11pdx74jb789a-curl-7.58.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/yzqpx6iaplvbk01ylwx4aga04bfm18f7-lzip-1.20.tar.gz.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/b8mfpaby4fixqhzs7xkgfl3nly5h5l8j-lzip-1.20.drv': 3 dependencies couldn't be built
error: build of '/nix/store/b8mfpaby4fixqhzs7xkgfl3nly5h5l8j-lzip-1.20.drv' failed
```
