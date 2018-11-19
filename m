From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.16.1 -> 2.16.4
Date: Mon, 19 Nov 2018 11:43:55 +0000
Message-ID: <50711.c439865899@nixpkgs.nixlore.dev>
In-Reply-To: <50711@nixpkgs.nixlore.dev>
References: <50711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50711#issuecomment-439865899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50711&attempt_id=3cc658a0-27bf-4d39-b859-a5f83687580d)

Attempted: librealsense

Partial log (click to expand)
```
ldconfig: Can't create temporary cache file /nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27/etc/ld.so.cache~: Permission denied
-- Installing: /nix/store/3pgnsm1a1lhzbjp6av3rvy0ajkq9q7n9-librealsense-2.16.4/lib/librealsense-file.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3pgnsm1a1lhzbjp6av3rvy0ajkq9q7n9-librealsense-2.16.4
shrinking /nix/store/3pgnsm1a1lhzbjp6av3rvy0ajkq9q7n9-librealsense-2.16.4/lib/librealsense2.so.2.16.4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3pgnsm1a1lhzbjp6av3rvy0ajkq9q7n9-librealsense-2.16.4/lib
patching script interpreter paths in /nix/store/3pgnsm1a1lhzbjp6av3rvy0ajkq9q7n9-librealsense-2.16.4
checking for references to /build in /nix/store/3pgnsm1a1lhzbjp6av3rvy0ajkq9q7n9-librealsense-2.16.4...
/nix/store/3pgnsm1a1lhzbjp6av3rvy0ajkq9q7n9-librealsense-2.16.4
```
