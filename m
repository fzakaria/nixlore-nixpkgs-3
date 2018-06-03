From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctags: fix source url
Date: Sun, 03 Jun 2018 15:54:43 +0000
Message-ID: <41382.c394171646@nixpkgs.nixlore.dev>
In-Reply-To: <41382@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382#issuecomment-394171646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41382&attempt_id=789c78ec-b7c0-4634-92e7-99714425267b)

Attempted: ctags

Partial log (click to expand)
```
cp ./ctags.1 /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816/share/man/man1/ctags.1  &&  chmod 644 /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816/share/man/man1/ctags.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816
shrinking /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816/bin/ctags
gzipping man pages under /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816/bin
patching script interpreter paths in /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816
checking for references to /build in /nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816...
/nix/store/cj15bjd6yidazyb98akdqss3ais83bg3-ctags-816
```
