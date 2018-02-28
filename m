From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mopidy-iris: 3.12.4 -> 3.14.0
Date: Wed, 28 Feb 2018 02:05:08 +0000
Message-ID: <35853.c369095512@nixpkgs.nixlore.dev>
In-Reply-To: <35853@nixpkgs.nixlore.dev>
References: <35853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35853#issuecomment-369095512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35853&attempt_id=24c204bf-8618-4c39-b05b-b4b9448b76e0)

Partial log (click to expand)
```
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/r0lzxfinfj4zpza29cvc9pj1sl28178r-rustc-1.24.0.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/pb2djlbc65vsdxms17jzkmikrqh9xq7s-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ikcfw3k6dq0sf3ll7q4smi6s590n929m-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5yq67z9hkzsp840g2m4mziaa16bn60h0-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ar3740wwpp3iiiw6d1fjd1rqq626zl5r-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1g1l4xvhpfznzgcqryd1k2dgbb1dw6h4-mopidy-2.1.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/x7qki2gha2y2gzqgyy30jqmfvid7i1h0-mopidy-local-images-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/50ph2qxps37m8hkqnrx9zalfb5j4pid9-Mopidy-Iris-3.14.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/50ph2qxps37m8hkqnrx9zalfb5j4pid9-Mopidy-Iris-3.14.0.drv' failed
```
