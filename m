From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: add $dev output
Date: Wed, 12 Sep 2018 05:29:59 +0000
Message-ID: <46558.c420517096@nixpkgs.nixlore.dev>
In-Reply-To: <46558@nixpkgs.nixlore.dev>
References: <46558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46558#issuecomment-420517096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46558&attempt_id=b3f96d97-68f2-408b-9f44-23804c5decb9)

Attempted: iproute

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jxn6wycxrylfhjnl8rwpdvh6q4925fn-iproute2-4.18.0/lib  /nix/store/0jxn6wycxrylfhjnl8rwpdvh6q4925fn-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/0jxn6wycxrylfhjnl8rwpdvh6q4925fn-iproute2-4.18.0
checking for references to /build in /nix/store/0jxn6wycxrylfhjnl8rwpdvh6q4925fn-iproute2-4.18.0...
moving /nix/store/0jxn6wycxrylfhjnl8rwpdvh6q4925fn-iproute2-4.18.0/sbin/* to /nix/store/0jxn6wycxrylfhjnl8rwpdvh6q4925fn-iproute2-4.18.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/hisrc6077y35i2qvwhb04ghc2x2pljnb-iproute2-4.18.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hisrc6077y35i2qvwhb04ghc2x2pljnb-iproute2-4.18.0-dev
checking for references to /build in /nix/store/hisrc6077y35i2qvwhb04ghc2x2pljnb-iproute2-4.18.0-dev...
/nix/store/0jxn6wycxrylfhjnl8rwpdvh6q4925fn-iproute2-4.18.0
```
