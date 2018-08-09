From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librealsense: 2.13.0 -> 2.14.1
Date: Thu, 09 Aug 2018 14:53:08 +0000
Message-ID: <44755.c411785952@nixpkgs.nixlore.dev>
In-Reply-To: <44755@nixpkgs.nixlore.dev>
References: <44755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44755#issuecomment-411785952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44755&attempt_id=7ddb3003-3746-44e2-aaff-5a950963ad8a)

Attempted: librealsense

Partial log (click to expand)
```
ldconfig: Can't create temporary cache file /nix/store/2qgjpsn1zkf0clvrrjympwf6ar2dx83r-glibc-2.27/etc/ld.so.cache~: Permission denied
-- Installing: /nix/store/2yhz75v8ylrggfvka3sdgsszg3s965rb-librealsense-2.14.1/lib/librealsense-file.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2yhz75v8ylrggfvka3sdgsszg3s965rb-librealsense-2.14.1
shrinking /nix/store/2yhz75v8ylrggfvka3sdgsszg3s965rb-librealsense-2.14.1/lib/librealsense2.so.2.14.1
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yhz75v8ylrggfvka3sdgsszg3s965rb-librealsense-2.14.1/lib
patching script interpreter paths in /nix/store/2yhz75v8ylrggfvka3sdgsszg3s965rb-librealsense-2.14.1
checking for references to /build in /nix/store/2yhz75v8ylrggfvka3sdgsszg3s965rb-librealsense-2.14.1...
/nix/store/2yhz75v8ylrggfvka3sdgsszg3s965rb-librealsense-2.14.1
```
