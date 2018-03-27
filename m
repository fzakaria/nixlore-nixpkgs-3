From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 1.5.0 -> 1.5.2
Date: Tue, 27 Mar 2018 21:34:24 +0000
Message-ID: <37943.c376683358@nixpkgs.nixlore.dev>
In-Reply-To: <37943@nixpkgs.nixlore.dev>
References: <37943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37943#issuecomment-376683358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37943&attempt_id=047f9774-435f-46dd-907e-5458d7d5df47)

Attempted: linuxPackages_latest.ena

Partial log (click to expand)
```
  LD [M]  /build/source/kernel/linux/ena/ena.ko
make[1]: Leaving directory '/nix/store/7wakk1ncw0vbyd11nia6x6nk2jcck208-linux-4.15.13-dev/lib/modules/4.15.13/build'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gdjajwk2si2mb72w0mxdhqmihpaklxbm-ena-1.5.2-4.15.13
strip is hashed (/nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip)
stripping (with command strip and flags -S) in /nix/store/gdjajwk2si2mb72w0mxdhqmihpaklxbm-ena-1.5.2-4.15.13/lib
patching script interpreter paths in /nix/store/gdjajwk2si2mb72w0mxdhqmihpaklxbm-ena-1.5.2-4.15.13
checking for references to /build in /nix/store/gdjajwk2si2mb72w0mxdhqmihpaklxbm-ena-1.5.2-4.15.13...
/nix/store/gdjajwk2si2mb72w0mxdhqmihpaklxbm-ena-1.5.2-4.15.13
```
