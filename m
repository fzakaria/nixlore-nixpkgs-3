From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libosinfo: 1.1.0 -> 1.2.0, osinfo-db: 20180903 -> 20180920
Date: Sat, 29 Sep 2018 05:24:39 +0000
Message-ID: <47509.c425617310@nixpkgs.nixlore.dev>
In-Reply-To: <47509@nixpkgs.nixlore.dev>
References: <47509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47509#issuecomment-425617310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47509&attempt_id=ebcb906c-bfc3-4f76-aef6-5bc04b95ea1d)

Attempted: libosinfo, osinfo-db

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pqzixqxjk4q8q9zzbgnzq1fgd2a4acfg-libosinfo-1.2.0-dev/lib
patching script interpreter paths in /nix/store/pqzixqxjk4q8q9zzbgnzq1fgd2a4acfg-libosinfo-1.2.0-dev
checking for references to /build in /nix/store/pqzixqxjk4q8q9zzbgnzq1fgd2a4acfg-libosinfo-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6mlsz5v79774vaz1d9yr7q3i346qg77a-libosinfo-1.2.0-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6mlsz5v79774vaz1d9yr7q3i346qg77a-libosinfo-1.2.0-devdoc
checking for references to /build in /nix/store/6mlsz5v79774vaz1d9yr7q3i346qg77a-libosinfo-1.2.0-devdoc...
/nix/store/wdmzn40pck5slqj3rlnjlf1zjsai4vxb-libosinfo-1.2.0
/nix/store/xrl1f9zzzrqvj8dv49gryiamv9x2rjsw-osinfo-db-20180920
```
