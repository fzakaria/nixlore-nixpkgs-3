From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Tue, 20 Nov 2018 00:31:32 +0000
Message-ID: <50527.c440092327@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-440092327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=1f280d16-57e3-4b79-95f1-dd1aa21a9af0)

Attempted: cmake, meson, ninja

Partial log (click to expand)
```
shrinking /nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1/bin/cpack
shrinking /nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1/bin/ctest
shrinking /nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1/bin/cmake
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1
/nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/7likmi7hhwzmi5mqsbi63ja4vkwwyfij-cmake-3.12.1...
```
