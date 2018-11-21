From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Misc fixes
Date: Wed, 21 Nov 2018 08:45:43 +0000
Message-ID: <50867.c440582872@nixpkgs.nixlore.dev>
In-Reply-To: <50867@nixpkgs.nixlore.dev>
References: <50867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50867#issuecomment-440582872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50867&attempt_id=4f3651d8-0beb-4b0e-8819-2a410c605e19)

Attempted: ao, mdbtools

Partial log (click to expand)
```
shrinking /nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01/bin/Studio
shrinking /nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01/lib/libfive-guile.so
shrinking /nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01/lib/libfive.so
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01/lib  /nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01/bin
patching script interpreter paths in /nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01
checking for references to /build in /nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01...
postPatchMkspecs
/nix/store/izsx44kjyx9ix31p2sdd7mg4n2inhzd5-libfive-2018-07-01
/nix/store/1zp03jc5n8njrf3lmsbq0bassb6xml5p-mdbtools-0.7.1
```
