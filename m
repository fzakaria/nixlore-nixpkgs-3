From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: 1.0.6 -> 1.0.13
Date: Wed, 28 Feb 2018 18:03:37 +0000
Message-ID: <36043.c369327822@nixpkgs.nixlore.dev>
In-Reply-To: <36043@nixpkgs.nixlore.dev>
References: <36043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36043#issuecomment-369327822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36043&attempt_id=ef01f318-729c-48cc-97dc-4cd0f602a233)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/17ynr3bvslpnzw7rmhgph8mqpsv6qrx6-sysbench-1.0.13
shrinking /nix/store/17ynr3bvslpnzw7rmhgph8mqpsv6qrx6-sysbench-1.0.13/bin/sysbench
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/17ynr3bvslpnzw7rmhgph8mqpsv6qrx6-sysbench-1.0.13/bin
patching script interpreter paths in /nix/store/17ynr3bvslpnzw7rmhgph8mqpsv6qrx6-sysbench-1.0.13
/nix/store/17ynr3bvslpnzw7rmhgph8mqpsv6qrx6-sysbench-1.0.13/share/sysbench/tests/test_run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/17ynr3bvslpnzw7rmhgph8mqpsv6qrx6-sysbench-1.0.13...
/nix/store/17ynr3bvslpnzw7rmhgph8mqpsv6qrx6-sysbench-1.0.13
```
