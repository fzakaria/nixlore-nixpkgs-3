From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: 1.3 -> 1.4
Date: Wed, 08 Aug 2018 20:52:37 +0000
Message-ID: <44750.c411548342@nixpkgs.nixlore.dev>
In-Reply-To: <44750@nixpkgs.nixlore.dev>
References: <44750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44750#issuecomment-411548342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44750&attempt_id=0e45adae-06c0-4ade-a4aa-a42c55358789)

Attempted: libbytesize

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vc409ahilsswx662lk3xp7yc5pdym6l4-libbytesize-1.4-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc409ahilsswx662lk3xp7yc5pdym6l4-libbytesize-1.4-dev/lib
patching script interpreter paths in /nix/store/vc409ahilsswx662lk3xp7yc5pdym6l4-libbytesize-1.4-dev
checking for references to /build in /nix/store/vc409ahilsswx662lk3xp7yc5pdym6l4-libbytesize-1.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/cmfdi6fkgx82whszwnr9mfay5n31zl64-libbytesize-1.4-devdoc
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cmfdi6fkgx82whszwnr9mfay5n31zl64-libbytesize-1.4-devdoc
checking for references to /build in /nix/store/cmfdi6fkgx82whszwnr9mfay5n31zl64-libbytesize-1.4-devdoc...
/nix/store/801z8cr9j157nl2sw0dgwy1qgwcplw4k-libbytesize-1.4
```
