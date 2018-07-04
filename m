From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: fix build with libuv 1.21 (on staging)
Date: Wed, 04 Jul 2018 23:42:47 +0000
Message-ID: <43052.c402572540@nixpkgs.nixlore.dev>
In-Reply-To: <43052@nixpkgs.nixlore.dev>
References: <43052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43052#issuecomment-402572540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43052&attempt_id=9313a3a7-6251-457e-b0fa-6ced888a91fe)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2/bin/cmake
shrinking /nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2/bin/ctest
shrinking /nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2/bin/cpack
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2/bin
patching script interpreter paths in /nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2
/nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2/share/cmake-3.11/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2/share/cmake-3.11/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2/share/cmake-3.11/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rqkg64ca6ipssy2zlylv4qa0anzshchj-cmake-3.11.2...
```
