From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: cleanup, 1.3.3 -> 1.3.5
Date: Mon, 05 Feb 2018 13:25:56 +0000
Message-ID: <34214.c363083699@nixpkgs.nixlore.dev>
In-Reply-To: <34214@nixpkgs.nixlore.dev>
References: <34214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34214#issuecomment-363083699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34214&attempt_id=857e1835-4da3-463b-bb29-f4669568c1df)

Partial log (click to expand)
```
shrinking /nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2/bin/cpack
shrinking /nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2/bin/ctest
shrinking /nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2/bin/cmake
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2
/nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qf32hr8r242dd45ij7ds2bflaiz1m0p9-cmake-3.10.2...
```
