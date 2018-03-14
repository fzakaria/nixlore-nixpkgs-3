From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: Setup default macOS flags
Date: Wed, 14 Mar 2018 20:30:59 +0000
Message-ID: <37015.c373164246@nixpkgs.nixlore.dev>
In-Reply-To: <37015@nixpkgs.nixlore.dev>
References: <37015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37015#issuecomment-373164246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37015&attempt_id=b7e1a0e2-7cb8-4fbc-b3b0-c8e1f63b445a)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2/bin/cpack
shrinking /nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2/bin/ctest
shrinking /nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2/bin/cmake
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2
/nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/59g8agbx11z6fjwkfyvqvi21yg0rbpz8-cmake-3.10.2...
```
