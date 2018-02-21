From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-up: 1.2.1 -> 1.3.2
Date: Wed, 21 Feb 2018 11:53:16 +0000
Message-ID: <35261.c367302904@nixpkgs.nixlore.dev>
In-Reply-To: <35261@nixpkgs.nixlore.dev>
References: <35261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35261#issuecomment-367302904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35261&attempt_id=d509da6e-c002-4d22-8b8e-eec7fc0ce3c2)

Partial log (click to expand)
```
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/mvg072gpj8hci2n8y958y4cswhpmhm3b-rustc-1.24.0.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/fnj6f8m4vvqwjbws23ck35jb0mm4fv01-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b83adcrhkgqnsqkfa6cn37xa8cizpl08-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jp5wan5xj5bhfd9l9y8c69b9jkqqm2r2-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/640jhpn2qkvs91mxl07x91y9n2c4a0mg-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5xrf6p0r3qhz7nhmkdfj7gxzwkw1ybga-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rh93gmglzczamdbbqncza2f5jq8mwn8k-gnome-themes-standard-3.22.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4wvl78k26cnwiivbzm168l1r7j344786-spice-up-1.3.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4wvl78k26cnwiivbzm168l1r7j344786-spice-up-1.3.2.drv' failed
```
