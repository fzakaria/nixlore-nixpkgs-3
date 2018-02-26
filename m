From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daemonize: 1.7.7 -> 1.7.8
Date: Mon, 26 Feb 2018 07:14:55 +0000
Message-ID: <35607.c368410350@nixpkgs.nixlore.dev>
In-Reply-To: <35607@nixpkgs.nixlore.dev>
References: <35607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35607#issuecomment-368410350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35607&attempt_id=9f5439a5-3262-4b59-9a5e-b648c80c7485)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8
shrinking /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8/sbin/daemonize
gzipping man pages under /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8/sbin
patching script interpreter paths in /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8
checking for references to /build in /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8...
moving /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8/sbin/* to /nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8/bin
/nix/store/i78qgqjffgsgvqpaw90pclcs6hp2azqi-daemonize-1.7.8
```
