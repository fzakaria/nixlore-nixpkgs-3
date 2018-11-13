From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add ctest support to setup hook
Date: Tue, 13 Nov 2018 20:32:28 +0000
Message-ID: <50323.c438426074@nixpkgs.nixlore.dev>
In-Reply-To: <50323@nixpkgs.nixlore.dev>
References: <50323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50323#issuecomment-438426074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50323&attempt_id=be6047ee-1a39-4b3e-8239-834e6f4141af)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1/bin/cpack
shrinking /nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1/bin/ctest
shrinking /nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1/bin/cmake
strip is /nix/store/a6cc0wimnbsrhbgy5axg7lq81akfy32y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1
/nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/qvjs7hccx24r8cwhvm3h243jq0zw97r5-bash-4.4-p23/bin/sh"
/nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qvjs7hccx24r8cwhvm3h243jq0zw97r5-bash-4.4-p23/bin/sh"
/nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qvjs7hccx24r8cwhvm3h243jq0zw97r5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/w7dn07m9g6rihpa6xkwkv573q3r4pq6c-cmake-3.12.1...
```
