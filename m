From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.7.2 -> 1.7.4
Date: Wed, 08 Aug 2018 21:21:34 +0000
Message-ID: <44732.c411556596@nixpkgs.nixlore.dev>
In-Reply-To: <44732@nixpkgs.nixlore.dev>
References: <44732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44732#issuecomment-411556596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44732&attempt_id=a8e155ff-5d54-4262-9e9e-681faf4790ca)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4/bin/dhtscanner
shrinking /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4/bin/dhtchat
shrinking /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4/bin/dhtnode
shrinking /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4/lib  /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4/bin
patching script interpreter paths in /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4
checking for references to /build in /nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4...
/nix/store/krmcqfxb8nscgy73s8a569fygw4rsavk-opendht-1.7.4
```
