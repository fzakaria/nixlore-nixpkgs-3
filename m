From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 20:24:02 +0000
Message-ID: <39940.c386424715@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386424715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=de4f83a8-049c-423a-94a2-0d40b4b3bb27)

Attempted: darwin.ICU, gettext

Partial log (click to expand)
```
cannot build derivation '/nix/store/ir63hjch8x19nhh8q9rmbrhw27s5vs9q-perl-5.24.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3w9pndkc9a1wcir9v00yq19j4zdkri2q-autoconf-2.69.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/592jxq02jbpd0z34hvza0jz88phzmhs9-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gjbgia5l5v4ygql9kdw7jxl4a8p80jzf-automake-1.16.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rpfjzdp1m27w2d53jyvxziif8lq020ah-perl-gettext-1.07.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ffn56aff5han9ca4qjv3vybqcq7z6v0m-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/k7jxi9wxkmqms0p1zl69ran86vgms1fn-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/x0hjbsynbmrjh1x5zn02kh45g6wl4k58-cctools-port-895.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/rxz5wrapgcyababa7ys29v5yw4ji88df-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
error: build of '/nix/store/592jxq02jbpd0z34hvza0jz88phzmhs9-gettext-0.19.8.drv', '/nix/store/rxz5wrapgcyababa7ys29v5yw4ji88df-ICU-osx-10.10.5.drv' failed
```
