From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.10.2 -> 3.11.2
Date: Sat, 19 May 2018 23:49:02 +0000
Message-ID: <40800.c390441026@nixpkgs.nixlore.dev>
In-Reply-To: <40800@nixpkgs.nixlore.dev>
References: <40800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40800#issuecomment-390441026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40800&attempt_id=e02ea2cd-f1d9-4a68-b546-68a1f062946e)

Attempted: cmake

Partial log (click to expand)
```
shrinking /nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2/bin/cpack
shrinking /nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2/bin/cmake
shrinking /nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2/bin/ctest
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2/bin
patching script interpreter paths in /nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2
/nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2/share/cmake-3.11/Modules/CPack.STGZ_Header.sh.in: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
/nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2/share/cmake-3.11/Modules/Squish4RunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
/nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2/share/cmake-3.11/Modules/SquishRunTestCase.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3r4wp5drzynkz6hccmjpifkzwgqbs5nb-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cshp7cnkbrzqrjx5in1gjmyszqpa9ynm-cmake-3.11.2...
```
