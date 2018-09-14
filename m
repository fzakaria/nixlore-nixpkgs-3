From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: add which to buildInputs
Date: Fri, 14 Sep 2018 17:02:55 +0000
Message-ID: <46635.c421422190@nixpkgs.nixlore.dev>
In-Reply-To: <46635@nixpkgs.nixlore.dev>
References: <46635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46635#issuecomment-421422190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46635&attempt_id=fa045e86-0318-4a2c-9efd-188ed06df711)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/sbin/nbd-client
shrinking /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/bin/nbd-server
shrinking /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/bin/nbd-trdump
gzipping man pages under /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/bin  /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/sbin
patching script interpreter paths in /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18
checking for references to /build in /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18...
moving /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/sbin/* to /nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18/bin
/nix/store/fdrw448yya0xqfjxs4jz37c7i2b1w8nk-nbd-3.18
```
