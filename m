From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 20:31:24 +0000
Message-ID: <42932.c402283609@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402283609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42932&attempt_id=363725fd-5920-4aa6-b555-74bcbff244c2)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2/bin/cpack
shrinking /nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2/bin/ctest
shrinking /nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2/bin/cmake
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2/bin
patching script interpreter paths in /nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2
/nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2/share/cmake-3.11/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2/share/cmake-3.11/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2/share/cmake-3.11/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/flxx347lzhifgi448bif4irimfwqqmxl-cmake-3.11.2...
```
