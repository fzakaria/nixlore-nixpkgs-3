From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon: 4.9.1 -> 4.10.0
Date: Sun, 18 Mar 2018 15:05:13 +0000
Message-ID: <37319.c374006361@nixpkgs.nixlore.dev>
In-Reply-To: <37319@nixpkgs.nixlore.dev>
References: <37319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37319#issuecomment-374006361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37319&attempt_id=032ac84a-9a04-4b1f-8a02-a92df8074d3b)

Attempted: libsForQt5.phonon

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6v8akaqyxpvv9q8vfvsyy98z0y0gbrsc-phonon-qt5-4.10.0/lib
patching script interpreter paths in /nix/store/6v8akaqyxpvv9q8vfvsyy98z0y0gbrsc-phonon-qt5-4.10.0
checking for references to /build in /nix/store/6v8akaqyxpvv9q8vfvsyy98z0y0gbrsc-phonon-qt5-4.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/l6r1lbz3pxn897f5pncybxsq4ykb4y2b-phonon-qt5-4.10.0-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6r1lbz3pxn897f5pncybxsq4ykb4y2b-phonon-qt5-4.10.0-dev/lib
patching script interpreter paths in /nix/store/l6r1lbz3pxn897f5pncybxsq4ykb4y2b-phonon-qt5-4.10.0-dev
checking for references to /build in /nix/store/l6r1lbz3pxn897f5pncybxsq4ykb4y2b-phonon-qt5-4.10.0-dev...
postPatchMkspecs
/nix/store/6v8akaqyxpvv9q8vfvsyy98z0y0gbrsc-phonon-qt5-4.10.0
```
