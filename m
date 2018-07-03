From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 20:26:23 +0000
Message-ID: <42932.c402282289@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402282289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42932&attempt_id=cfb204e6-0723-4a13-b8be-e465f0229e35)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2/bin/cmake
shrinking /nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2/bin/ctest
shrinking /nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2/bin/cpack
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2/bin
patching script interpreter paths in /nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2
/nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2/share/cmake-3.11/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2/share/cmake-3.11/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2/share/cmake-3.11/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h68pnwhkxc3jbr6d1ylgyydnqc97wx4h-cmake-3.11.2...
```
