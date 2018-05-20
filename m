From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] cmake: don't override cmakeDir when set
Date: Sun, 20 May 2018 08:00:17 +0000
Message-ID: <40687.c390464582@nixpkgs.nixlore.dev>
In-Reply-To: <40687@nixpkgs.nixlore.dev>
References: <40687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40687#issuecomment-390464582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40687&attempt_id=431a99e4-4a74-49e1-a2ff-7622c4b13a78)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2/bin/cpack
shrinking /nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2/bin/ctest
shrinking /nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2/bin/cmake
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2
/nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ipwrqln1ln9d8gsb1mm75rymwwl3lqw6-cmake-3.10.2...
```
