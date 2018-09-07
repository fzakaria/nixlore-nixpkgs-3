From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.05 -> 18.08
Date: Fri, 07 Sep 2018 00:38:09 +0000
Message-ID: <46245.c419284292@nixpkgs.nixlore.dev>
In-Reply-To: <46245@nixpkgs.nixlore.dev>
References: <46245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46245#issuecomment-419284292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46245&attempt_id=8607016c-1457-41c2-8511-b43120085f6e)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k1b8gnilxjplvyww33lwsxjr1pkff6zr-mediainfo-18.08
shrinking /nix/store/k1b8gnilxjplvyww33lwsxjr1pkff6zr-mediainfo-18.08/bin/mediainfo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1b8gnilxjplvyww33lwsxjr1pkff6zr-mediainfo-18.08/bin
patching script interpreter paths in /nix/store/k1b8gnilxjplvyww33lwsxjr1pkff6zr-mediainfo-18.08
checking for references to /build in /nix/store/k1b8gnilxjplvyww33lwsxjr1pkff6zr-mediainfo-18.08...
/nix/store/k1b8gnilxjplvyww33lwsxjr1pkff6zr-mediainfo-18.08
```
