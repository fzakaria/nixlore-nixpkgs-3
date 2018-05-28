From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Mon, 28 May 2018 18:35:06 +0000
Message-ID: <40925.c392584054@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-392584054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=7daf2c5b-9d30-4c81-9f96-dbdfd6964f56)

Attempted: invoice2data

Partial log (click to expand)
```
cannot build derivation '/nix/store/bifwspn44j53k8xhd2v2pvlzld61bwmr-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3gwa27rlblgcgi3hnr3pnyfhli298pv3-qtsvg-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i0ly92kk2klrz2x9lvf8c25s24kral80-xpdf-4.00.drv': 2 dependencies couldn't be built
make[3]: Entering directory '/private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/build/x86_64-apple-darwin/llvm/build'
building of '/nix/store/0qnyf3f1j5l4ivv5aviqcnn8xkps1j3i-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/yhvwdm853yydjy1ck6g7ikg3z5xy31nc-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y07yvgardic0qn2pnmqz0rg3f928zd4s-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/m743mipdq5b553gvl70bn3rh3n615943-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k6k877b5wy5hgi8g6mzx5nlgpivl3z3k-python3.6-invoice2data-0.2.93.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/k6k877b5wy5hgi8g6mzx5nlgpivl3z3k-python3.6-invoice2data-0.2.93.drv' failed
```
