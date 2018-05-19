From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.10.2 -> 3.11.2
Date: Sat, 19 May 2018 23:52:59 +0000
Message-ID: <40800.c390441190@nixpkgs.nixlore.dev>
In-Reply-To: <40800@nixpkgs.nixlore.dev>
References: <40800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40800#issuecomment-390441190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40800&attempt_id=74381964-3072-426d-90c0-520c7d6d94f5)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2/bin/cpack
shrinking /nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2/bin/ctest
shrinking /nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2/bin/cmake
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2/bin
patching script interpreter paths in /nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2
/nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2/share/cmake-3.11/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2/share/cmake-3.11/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2/share/cmake-3.11/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/40m76ypxwzspbl1s6hibc8pp5k7nmbzl-cmake-3.11.2...
```
