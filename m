From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libosinfo: 1.1.0 -> 1.2.0, osinfo-db: 20180903 -> 20180920
Date: Sun, 30 Sep 2018 05:43:21 +0000
Message-ID: <47509.c425696418@nixpkgs.nixlore.dev>
In-Reply-To: <47509@nixpkgs.nixlore.dev>
References: <47509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47509#issuecomment-425696418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47509&attempt_id=67f4827d-19c0-4aca-a63a-e60c568f1b57)

Attempted: libosinfo, osinfo-db

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dbbpfv5lhi90x9qcd6zy1l32dj95xdp-libosinfo-1.2.0-dev/lib
patching script interpreter paths in /nix/store/1dbbpfv5lhi90x9qcd6zy1l32dj95xdp-libosinfo-1.2.0-dev
checking for references to /build in /nix/store/1dbbpfv5lhi90x9qcd6zy1l32dj95xdp-libosinfo-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/h7q7rh40rzflp4bj7y5c79ckya12xvhb-libosinfo-1.2.0-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/h7q7rh40rzflp4bj7y5c79ckya12xvhb-libosinfo-1.2.0-devdoc
checking for references to /build in /nix/store/h7q7rh40rzflp4bj7y5c79ckya12xvhb-libosinfo-1.2.0-devdoc...
/nix/store/cf506ijv5j5azj18xh9zkwr7jg17zblp-libosinfo-1.2.0
/nix/store/xrl1f9zzzrqvj8dv49gryiamv9x2rjsw-osinfo-db-20180920
```
