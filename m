From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peek: 1.2.0 -> 1.2.2
Date: Wed, 28 Feb 2018 12:11:15 +0000
Message-ID: <35956.c369220779@nixpkgs.nixlore.dev>
In-Reply-To: <35956@nixpkgs.nixlore.dev>
References: <35956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35956#issuecomment-369220779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35956&attempt_id=7746fe6f-d223-46f7-9da2-2dea2721e783)

Partial log (click to expand)
```
   Compiling libc v0.0.0 (file:///build/rustc-1.24.0-src/src/rustc/libc_shim)
   Compiling std_unicode v0.0.0 (file:///build/rustc-1.24.0-src/src/libstd_unicode)
   Compiling panic_abort v0.0.0 (file:///build/rustc-1.24.0-src/src/libpanic_abort)
   Compiling alloc v0.0.0 (file:///build/rustc-1.24.0-src/src/liballoc)
building of '/nix/store/r0lzxfinfj4zpza29cvc9pj1sl28178r-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pb2djlbc65vsdxms17jzkmikrqh9xq7s-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ikcfw3k6dq0sf3ll7q4smi6s590n929m-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ar3740wwpp3iiiw6d1fjd1rqq626zl5r-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5qjjcv1i856sp2g1yhifzbh96v3i1q05-peek-1.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5qjjcv1i856sp2g1yhifzbh96v3i1q05-peek-1.2.2.drv' failed
```
