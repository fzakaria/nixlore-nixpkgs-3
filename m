From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.2.1 -> 2.3.11
Date: Tue, 06 Feb 2018 05:38:34 +0000
Message-ID: <34650.c363316546@nixpkgs.nixlore.dev>
In-Reply-To: <34650@nixpkgs.nixlore.dev>
References: <34650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34650#issuecomment-363316546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34650&attempt_id=7cc5127a-3458-4f41-b147-f66d9c063dae)

Partial log (click to expand)
```
-- Installing: /nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11/lib/bear/libear.dylib
-- Installing: /nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11/bin/bear
-- Installing: /nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11/share/man/man1/bear.1
post-installation fixup
gzipping man pages under /nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11/lib  /nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11/bin
patching script interpreter paths in /nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11
/nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/qnmaimhbag8r8ig74gcg2ff4y97ffa9m-python-2.7.14/bin/python"
/nix/store/i8pdwbfdyknpybw9pxfsyb98rzr53n95-bear-2.3.11
```
