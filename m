From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: 3.10.0 -> 3.10.1
Date: Tue, 20 Feb 2018 18:22:29 +0000
Message-ID: <35215.c367070537@nixpkgs.nixlore.dev>
In-Reply-To: <35215@nixpkgs.nixlore.dev>
References: <35215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35215#issuecomment-367070537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35215&attempt_id=389eacc4-b67b-4382-8902-388f3b418bc6)

Partial log (click to expand)
```
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
building of '/nix/store/mvg072gpj8hci2n8y958y4cswhpmhm3b-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fnj6f8m4vvqwjbws23ck35jb0mm4fv01-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b83adcrhkgqnsqkfa6cn37xa8cizpl08-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jp5wan5xj5bhfd9l9y8c69b9jkqqm2r2-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/640jhpn2qkvs91mxl07x91y9n2c4a0mg-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5xrf6p0r3qhz7nhmkdfj7gxzwkw1ybga-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/swddj59lylpkf2i1knzlm4gpwf4qspl1-gpodder-3.10.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/swddj59lylpkf2i1knzlm4gpwf4qspl1-gpodder-3.10.1.drv' failed
```
