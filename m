From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: 3.12.9 -> 3.12.10
Date: Wed, 06 Jun 2018 09:53:16 +0000
Message-ID: <41555.c395013230@nixpkgs.nixlore.dev>
In-Reply-To: <41555@nixpkgs.nixlore.dev>
References: <41555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41555#issuecomment-395013230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41555&attempt_id=313fb6ca-31f3-4bc5-b397-cbe6f309c540)

Attempted: ipopt

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-ipopt-3.12.10.drv-0/Ipopt-3.12.10'
Run make install-doxydoc to generate and install Doxygen documentation.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-ipopt-3.12.10.drv-0/Ipopt-3.12.10'
make[1]: Leaving directory '/private/tmp/nix-build-ipopt-3.12.10.drv-0/Ipopt-3.12.10'
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/06lcfds0gds4k89jvlvajqrzrqlw64ww-ipopt-3.12.10/lib
patching script interpreter paths in /nix/store/06lcfds0gds4k89jvlvajqrzrqlw64ww-ipopt-3.12.10
/nix/store/06lcfds0gds4k89jvlvajqrzrqlw64ww-ipopt-3.12.10
```
