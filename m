From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix build and setup hook
Date: Tue, 15 May 2018 20:16:43 +0000
Message-ID: <40566.c389299049@nixpkgs.nixlore.dev>
In-Reply-To: <40566@nixpkgs.nixlore.dev>
References: <40566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40566#issuecomment-389299049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40566&attempt_id=09e6bd7d-e505-47eb-a5f4-d32c237e7f13)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2/bin/cpack
shrinking /nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2/bin/cmake
shrinking /nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2/bin/ctest
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2/bin
patching script interpreter paths in /nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2
/nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2/share/cmake-3.10/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
/nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2/share/cmake-3.10/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
/nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2/share/cmake-3.10/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/c4pcj6xcsy9f0f100pyyirg0a3azavp0-cmake-3.10.2...
```
