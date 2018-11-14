From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.7 -> 2.9
Date: Wed, 14 Nov 2018 21:51:14 +0000
Message-ID: <50362.c438831798@nixpkgs.nixlore.dev>
In-Reply-To: <50362@nixpkgs.nixlore.dev>
References: <50362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50362#issuecomment-438831798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50362&attempt_id=e6824a31-6b7d-467a-bc16-2d5f87384eb7)

Attempted: x265

Partial log (click to expand)
```
shrinking /nix/store/5qq0rlxln2j8jxqy7sv03y16msak208w-cmake-3.12.1/bin/ctest
strip is /nix/store/1nj4j6krp1bbmgkfxvs8108n9zl92ak6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qq0rlxln2j8jxqy7sv03y16msak208w-cmake-3.12.1/bin
patching script interpreter paths in /nix/store/5qq0rlxln2j8jxqy7sv03y16msak208w-cmake-3.12.1
/nix/store/5qq0rlxln2j8jxqy7sv03y16msak208w-cmake-3.12.1/share/cmake-3.12/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/wmy5z3c4j66i5cgn895iingvk90idcj8-bash-4.4-p23/bin/sh"
/nix/store/5qq0rlxln2j8jxqy7sv03y16msak208w-cmake-3.12.1/share/cmake-3.12/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/wmy5z3c4j66i5cgn895iingvk90idcj8-bash-4.4-p23/bin/sh"
/nix/store/5qq0rlxln2j8jxqy7sv03y16msak208w-cmake-3.12.1/share/cmake-3.12/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/wmy5z3c4j66i5cgn895iingvk90idcj8-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5qq0rlxln2j8jxqy7sv03y16msak208w-cmake-3.12.1...
cannot build derivation '/nix/store/wczp0479ap1clf2j10xzr3ysc1kqnh6q-x265-2.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wczp0479ap1clf2j10xzr3ysc1kqnh6q-x265-2.9.drv' failed
```
