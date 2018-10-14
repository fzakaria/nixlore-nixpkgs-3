From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.15.0 -> 2.16.1
Date: Sun, 14 Oct 2018 14:37:25 +0000
Message-ID: <48411.c429631584@nixpkgs.nixlore.dev>
In-Reply-To: <48411@nixpkgs.nixlore.dev>
References: <48411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48411#issuecomment-429631584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48411&attempt_id=bbbfa1f4-dd89-4bc0-b6be-d102dd3f0892)

Attempted: librealsense

Partial log (click to expand)
```
ldconfig: Can't create temporary cache file /nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27/etc/ld.so.cache~: Permission denied
-- Installing: /nix/store/v4pry7qaqjia4syfhrcm4lbgc0vpxfms-librealsense-2.16.1/lib/librealsense-file.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v4pry7qaqjia4syfhrcm4lbgc0vpxfms-librealsense-2.16.1
shrinking /nix/store/v4pry7qaqjia4syfhrcm4lbgc0vpxfms-librealsense-2.16.1/lib/librealsense2.so.2.16.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4pry7qaqjia4syfhrcm4lbgc0vpxfms-librealsense-2.16.1/lib
patching script interpreter paths in /nix/store/v4pry7qaqjia4syfhrcm4lbgc0vpxfms-librealsense-2.16.1
checking for references to /build in /nix/store/v4pry7qaqjia4syfhrcm4lbgc0vpxfms-librealsense-2.16.1...
/nix/store/v4pry7qaqjia4syfhrcm4lbgc0vpxfms-librealsense-2.16.1
```
