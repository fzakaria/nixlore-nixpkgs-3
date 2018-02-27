From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcomp: 3.5.0.32 -> 3.5.0.33
Date: Tue, 27 Feb 2018 06:27:26 +0000
Message-ID: <35820.c368761492@nixpkgs.nixlore.dev>
In-Reply-To: <35820@nixpkgs.nixlore.dev>
References: <35820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35820#issuecomment-368761492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35820&attempt_id=862bdcac-0bb5-491d-a3d7-3ad057134af8)

Partial log (click to expand)
```
ldconfig: Warning: ignoring configuration file that cannot be opened: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/etc/ld.so.conf: No such file or directory
ldconfig: Can't create temporary cache file /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/etc/ld.so.cache~: Permission denied
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mc3jmk1ka7ny9byjwxavx5mdcrxb4kdb-libxcomp-3.5.0.33
shrinking /nix/store/mc3jmk1ka7ny9byjwxavx5mdcrxb4kdb-libxcomp-3.5.0.33/lib/libXcomp.so.3.5.0.33
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mc3jmk1ka7ny9byjwxavx5mdcrxb4kdb-libxcomp-3.5.0.33/lib 
patching script interpreter paths in /nix/store/mc3jmk1ka7ny9byjwxavx5mdcrxb4kdb-libxcomp-3.5.0.33
checking for references to /tmp/nix-build-libxcomp-3.5.0.33.drv-0 in /nix/store/mc3jmk1ka7ny9byjwxavx5mdcrxb4kdb-libxcomp-3.5.0.33...
/nix/store/mc3jmk1ka7ny9byjwxavx5mdcrxb4kdb-libxcomp-3.5.0.33
```
