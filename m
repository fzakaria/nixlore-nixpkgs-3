From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Mon, 14 May 2018 16:38:51 +0000
Message-ID: <40040.c388882335@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388882335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=28053369-8ec0-4014-9fc9-eeabe90788e1)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
cannot build derivation '/nix/store/zd4akdn8i2p5yw3lw7dp2lxjgr3gaxqf-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rh1wza313d3c53wpb1qp54lh3691dmxy-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/sxw290nkmnhq4l5agsv2fn03q2n2i97z-libkrb5-1.15.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/kwg9p7hy2fy1fpa88clynn01j8ia15gy-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qmzhxg91byns1d4mrbqknzx9zynywcp0-nghttp2-1.24.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2ws7qqjwg6j4h4a3176g5ikijrb9vwj1-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/f2aywwxvjp1igpy4431f7ly2n6ijc1dc-config.guess?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xdaj58767pq1cjjr9zvr3ygp8aprn3m4-config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1m0h9y7kv1nibdxymibsc8ibd2bn7p8k-gnu-config-2016-12-31.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1m0h9y7kv1nibdxymibsc8ibd2bn7p8k-gnu-config-2016-12-31.drv', '/nix/store/qkdzyxyb0v510yb43lh0xw1c2qwbhi8y-binutils-wrapper-2.30.drv' failed
```
