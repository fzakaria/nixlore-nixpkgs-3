From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.14 -> 3.3.15
Date: Fri, 07 Sep 2018 09:54:25 +0000
Message-ID: <46305.c419387814@nixpkgs.nixlore.dev>
In-Reply-To: <46305@nixpkgs.nixlore.dev>
References: <46305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46305#issuecomment-419387814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46305&attempt_id=f11247d5-04fd-412c-b829-3ff544297d91)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/bin/arangobench
shrinking /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/bin/arangoimp
shrinking /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/sbin/arangod
gzipping man pages under /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/bin  /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/sbin
patching script interpreter paths in /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15
checking for references to /build in /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15...
moving /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/sbin/* to /nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15/bin
/nix/store/6yy88c83l4yg2p78wyavf8ck8702m3zw-arangodb-3.3.15
```
