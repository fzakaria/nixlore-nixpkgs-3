From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb: 5.0.0 -> 5.1.0
Date: Thu, 12 Apr 2018 11:27:26 +0000
Message-ID: <38836.c380772680@nixpkgs.nixlore.dev>
In-Reply-To: <38836@nixpkgs.nixlore.dev>
References: <38836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38836#issuecomment-380772680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38836&attempt_id=cd86664d-1c95-4140-b353-758b1bcaedcc)

Attempted: openvdb

Partial log (click to expand)
```
    popd > /dev/null
Copied libopenvdb to /nix/store/adxf4k19v2f5kb100ssl0xlsqlhvq64w-openvdb-5.1.0/lib
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/adxf4k19v2f5kb100ssl0xlsqlhvq64w-openvdb-5.1.0
shrinking /nix/store/adxf4k19v2f5kb100ssl0xlsqlhvq64w-openvdb-5.1.0/lib/libopenvdb.so.5.1.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/adxf4k19v2f5kb100ssl0xlsqlhvq64w-openvdb-5.1.0/lib
patching script interpreter paths in /nix/store/adxf4k19v2f5kb100ssl0xlsqlhvq64w-openvdb-5.1.0
checking for references to /build in /nix/store/adxf4k19v2f5kb100ssl0xlsqlhvq64w-openvdb-5.1.0...
/nix/store/adxf4k19v2f5kb100ssl0xlsqlhvq64w-openvdb-5.1.0
```
