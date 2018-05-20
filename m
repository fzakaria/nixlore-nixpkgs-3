From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] cmake: don't override cmakeDir when set
Date: Sun, 20 May 2018 05:32:31 +0000
Message-ID: <40687.c390459125@nixpkgs.nixlore.dev>
In-Reply-To: <40687@nixpkgs.nixlore.dev>
References: <40687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40687#issuecomment-390459125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40687&attempt_id=f4395ed9-901a-4162-abfa-75df9f6865d7)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2/bin/cmake
shrinking /nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2/bin/ctest
shrinking /nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2/bin/cpack
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2
/nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
/nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
/nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/0mi0j5iw3q5q18xrxsq1j0fwk99s06ak-cmake-3.10.2...
```
