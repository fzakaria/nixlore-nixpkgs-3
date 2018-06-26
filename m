From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 2.0.12 -> 2.0.14
Date: Tue, 26 Jun 2018 18:54:24 +0000
Message-ID: <42627.c400424552@nixpkgs.nixlore.dev>
In-Reply-To: <42627@nixpkgs.nixlore.dev>
References: <42627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42627#issuecomment-400424552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42627&attempt_id=5077da7b-2f6b-491e-8c07-d53ebf191dd8)

Attempted: trezord

Partial log (click to expand)
```
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14
/nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/windows/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/flat-install/install.pkg/scripts/postinstall: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/flat-install/install.pkg/scripts/preinstall: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/flat-uninstall/uninstall.pkg/scripts/postinstall: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/macos/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14/share/go/src/github.com/trezor/trezord-go/release/linux/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8696jwpmyldkzh5hx9vpyl94wha4h5q9-trezord-go-2.0.14...
/nix/store/b4bjlf9s0qg5jpkrqmrqp2gsxsirdzmy-trezord-go-2.0.14-bin
```
