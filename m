From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.tlc: 20171206 -> 20180316
Date: Tue, 22 May 2018 18:44:18 +0000
Message-ID: <40927.c391099007@nixpkgs.nixlore.dev>
In-Reply-To: <40927@nixpkgs.nixlore.dev>
References: <40927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40927#issuecomment-391099007
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40927&attempt_id=31f05a52-5bb1-43b9-9b91-5c0566b08252)

Attempted: coqPackages.tlc

Partial log (click to expand)
```
make[1]: Entering directory '/private/tmp/nix-build-coq8.7-tlc-20180316.drv-0/tlc-20180316/src'
rm -rf /nix/store/9s2d0lpzd6cm5y6i197y8jp6liakhrgy-coq8.7-tlc-20180316/lib/coq/8.7/user-contrib/TLC
mkdir -p /nix/store/9s2d0lpzd6cm5y6i197y8jp6liakhrgy-coq8.7-tlc-20180316/lib/coq/8.7/user-contrib/TLC
install -m 644 *.v *.vo *.glob Makefile Makefile.coq /nix/store/9s2d0lpzd6cm5y6i197y8jp6liakhrgy-coq8.7-tlc-20180316/lib/coq/8.7/user-contrib/TLC
make[1]: Leaving directory '/private/tmp/nix-build-coq8.7-tlc-20180316.drv-0/tlc-20180316/src'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9s2d0lpzd6cm5y6i197y8jp6liakhrgy-coq8.7-tlc-20180316/lib
patching script interpreter paths in /nix/store/9s2d0lpzd6cm5y6i197y8jp6liakhrgy-coq8.7-tlc-20180316
/nix/store/9s2d0lpzd6cm5y6i197y8jp6liakhrgy-coq8.7-tlc-20180316
```
