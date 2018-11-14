From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.7 -> 2.9
Date: Wed, 14 Nov 2018 21:50:14 +0000
Message-ID: <50362.c438831510@nixpkgs.nixlore.dev>
In-Reply-To: <50362@nixpkgs.nixlore.dev>
References: <50362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50362#issuecomment-438831510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50362&attempt_id=46724ad7-8a4a-4d85-bb8b-490826d70978)

Attempted: x265

Partial log (click to expand)
```
shrinking /nix/store/72p4banhmcrhqp634spimh7whpmvz2by-cmake-3.12.1/bin/cmake
strip is /nix/store/a6cc0wimnbsrhbgy5axg7lq81akfy32y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/72p4banhmcrhqp634spimh7whpmvz2by-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/72p4banhmcrhqp634spimh7whpmvz2by-cmake-3.12.1
/nix/store/72p4banhmcrhqp634spimh7whpmvz2by-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/qvjs7hccx24r8cwhvm3h243jq0zw97r5-bash-4.4-p23/bin/sh"
/nix/store/72p4banhmcrhqp634spimh7whpmvz2by-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qvjs7hccx24r8cwhvm3h243jq0zw97r5-bash-4.4-p23/bin/sh"
/nix/store/72p4banhmcrhqp634spimh7whpmvz2by-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qvjs7hccx24r8cwhvm3h243jq0zw97r5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/72p4banhmcrhqp634spimh7whpmvz2by-cmake-3.12.1...
cannot build derivation '/nix/store/ifp353kidlxpsfclaqhi05l1j55rxmwy-x265-2.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ifp353kidlxpsfclaqhi05l1j55rxmwy-x265-2.9.drv' failed
```
