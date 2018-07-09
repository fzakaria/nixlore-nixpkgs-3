From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: backport fix
Date: Mon, 09 Jul 2018 00:05:32 +0000
Message-ID: <43234.c403327832@nixpkgs.nixlore.dev>
In-Reply-To: <43234@nixpkgs.nixlore.dev>
References: <43234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43234#issuecomment-403327832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43234&attempt_id=593c4040-deaa-4101-bbf0-1804c6b422fa)

Attempted: openblas

Partial log (click to expand)
```
cannot build derivation '/nix/store/gb4rc2r1h0g4pc6bmaafhhfg766yymbm-texinfo-6.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/aas4a5ipx5cfi1alnnr66c31g1r5jr5y-gfortran-7.3.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/i1mgrrlfzdgwq6jglqfih3vhk00czqd0-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1lmlvpfbn22w9sy293jxz62rj2l77b2f-nghttp2-1.32.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fzvm25lysd2d4xm0yawyq3sh3js03vc4-curl-7.60.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gcgy6ia0dwa78hcrk0d8lzmg7z2pip7p-gfortran-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/98z98k2gsagdjmcjq4naibmr6wxnf5vg-1667.patch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9wz392jn13q9b16lh9pb5rhjvckqsy01-source.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/r4kmyblsccmxcrb15xkdppp1y7l837gk-openblas-0.3.1.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/r4kmyblsccmxcrb15xkdppp1y7l837gk-openblas-0.3.1.drv' failed
```
