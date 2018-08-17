From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.14.1 -> 2.15.0
Date: Fri, 17 Aug 2018 07:25:11 +0000
Message-ID: <45204.c413781235@nixpkgs.nixlore.dev>
In-Reply-To: <45204@nixpkgs.nixlore.dev>
References: <45204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45204#issuecomment-413781235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45204&attempt_id=59ffeef5-fdae-44e3-be89-7ec309aff295)

Attempted: librealsense

Partial log (click to expand)
```
ldconfig: Can't create temporary cache file /nix/store/2qgjpsn1zkf0clvrrjympwf6ar2dx83r-glibc-2.27/etc/ld.so.cache~: Permission denied
-- Installing: /nix/store/n7n51ljpns5c0i10kmdrmzj177yr5r53-librealsense-2.15.0/lib/librealsense-file.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n7n51ljpns5c0i10kmdrmzj177yr5r53-librealsense-2.15.0
shrinking /nix/store/n7n51ljpns5c0i10kmdrmzj177yr5r53-librealsense-2.15.0/lib/librealsense2.so.2.15.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7n51ljpns5c0i10kmdrmzj177yr5r53-librealsense-2.15.0/lib
patching script interpreter paths in /nix/store/n7n51ljpns5c0i10kmdrmzj177yr5r53-librealsense-2.15.0
checking for references to /build in /nix/store/n7n51ljpns5c0i10kmdrmzj177yr5r53-librealsense-2.15.0...
/nix/store/n7n51ljpns5c0i10kmdrmzj177yr5r53-librealsense-2.15.0
```
