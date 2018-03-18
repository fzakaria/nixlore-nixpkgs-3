From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.quazip: 0.7.1 -> 0.7.3
Date: Sun, 18 Mar 2018 17:48:14 +0000
Message-ID: <37334.c374022312@nixpkgs.nixlore.dev>
In-Reply-To: <37334@nixpkgs.nixlore.dev>
References: <37334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37334#issuecomment-374022312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37334&attempt_id=fa75e068-8e6d-4a77-a848-9af9819503dc)

Attempted: libsForQt5.quazip

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6f9f2wj2dzpcgw6gjfvky89140r9csji-quazip-0.7.3
shrinking /nix/store/6f9f2wj2dzpcgw6gjfvky89140r9csji-quazip-0.7.3/lib/libquazip.so.1.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6f9f2wj2dzpcgw6gjfvky89140r9csji-quazip-0.7.3/lib
patching script interpreter paths in /nix/store/6f9f2wj2dzpcgw6gjfvky89140r9csji-quazip-0.7.3
checking for references to /build in /nix/store/6f9f2wj2dzpcgw6gjfvky89140r9csji-quazip-0.7.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/6f9f2wj2dzpcgw6gjfvky89140r9csji-quazip-0.7.3
```
