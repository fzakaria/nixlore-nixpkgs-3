From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: init at 0.5.0
Date: Wed, 14 Feb 2018 00:33:19 +0000
Message-ID: <34904.c365454287@nixpkgs.nixlore.dev>
In-Reply-To: <34904@nixpkgs.nixlore.dev>
References: <34904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34904#issuecomment-365454287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34904&attempt_id=07290409-e6d6-498c-a431-43cfdc557929)

Partial log (click to expand)
```
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_lint)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_passes)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_mir)
building of '/nix/store/1vbyjba76gw7jcs9g5sqyb2bxsb0xpln-rustc-1.22.1.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/wjjfbzq8gfxgbd3f426j8syljcqjdsk1-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bvngc1qvckx0cm4lbcvjalnzi4bdy4dz-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nc7c8wvqfs5yhsl6i3xl964in1b8s264-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2ld3bnfb9prpkii1kk08xw42fa0g7q1h-gst-vaapi-1.12.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9vvbm6270018fgw0bd2fkvpa4xcdk1ih-mapmap-0.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9vvbm6270018fgw0bd2fkvpa4xcdk1ih-mapmap-0.5.0.drv' failed
```
