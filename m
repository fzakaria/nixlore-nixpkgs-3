From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomodifytags: unstable-2017-12-14 -> unstable-2018-09-14
Date: Fri, 28 Sep 2018 18:09:18 +0000
Message-ID: <47467.c425520837@nixpkgs.nixlore.dev>
In-Reply-To: <47467@nixpkgs.nixlore.dev>
References: <47467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47467#issuecomment-425520837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47467&attempt_id=42652ab2-cdcb-46d6-a141-7ebbb9ef4512)

Attempted: gomodifytags

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bi8f57ja0zdl946nd0ma5xfnd9pzjxw8-gomodifytags-unstable-2018-09-14-bin
shrinking /nix/store/bi8f57ja0zdl946nd0ma5xfnd9pzjxw8-gomodifytags-unstable-2018-09-14-bin/bin/gomodifytags
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi8f57ja0zdl946nd0ma5xfnd9pzjxw8-gomodifytags-unstable-2018-09-14-bin/bin
patching script interpreter paths in /nix/store/bi8f57ja0zdl946nd0ma5xfnd9pzjxw8-gomodifytags-unstable-2018-09-14-bin
checking for references to /build in /nix/store/bi8f57ja0zdl946nd0ma5xfnd9pzjxw8-gomodifytags-unstable-2018-09-14-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/bi8f57ja0zdl946nd0ma5xfnd9pzjxw8-gomodifytags-unstable-2018-09-14-bin
```
