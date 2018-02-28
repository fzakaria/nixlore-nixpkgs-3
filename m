From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-xmpp-receipts: 0.7 -> 0.8
Date: Wed, 28 Feb 2018 13:12:13 +0000
Message-ID: <35965.c369234690@nixpkgs.nixlore.dev>
In-Reply-To: <35965@nixpkgs.nixlore.dev>
References: <35965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35965#issuecomment-369234690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35965&attempt_id=89698e75-4cf3-4655-8bd0-66e8f56b8a3d)

Partial log (click to expand)
```
   Compiling panic_abort v0.0.0 (file:///build/rustc-1.24.0-src/src/libpanic_abort)
   Compiling alloc v0.0.0 (file:///build/rustc-1.24.0-src/src/liballoc)
building of '/nix/store/r0lzxfinfj4zpza29cvc9pj1sl28178r-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/pb2djlbc65vsdxms17jzkmikrqh9xq7s-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ikcfw3k6dq0sf3ll7q4smi6s590n929m-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5yq67z9hkzsp840g2m4mziaa16bn60h0-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6ff3k56khdmxnbfkqz30a99f3m85b9sp-farstream-0.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ls3ha75b00mzj71cwbr3dnz5zwn55jjf-pidgin-2.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mk1vshl753j1fyirgxkp1994xmcfd1k4-pidgin-xmpp-receipts-0.8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mk1vshl753j1fyirgxkp1994xmcfd1k4-pidgin-xmpp-receipts-0.8.drv' failed
```
