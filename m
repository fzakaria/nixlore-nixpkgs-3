From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-mapnik: Fix build
Date: Sun, 30 Sep 2018 15:55:36 +0000
Message-ID: <47557.c425730770@nixpkgs.nixlore.dev>
In-Reply-To: <47557@nixpkgs.nixlore.dev>
References: <47557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47557#issuecomment-425730770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47557&attempt_id=cfc2dc75-bbaf-4349-91c3-731797799d0c)

Attempted: python2Packages.python-mapnik, python3Packages.python-mapnik

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7x8cpf1fgbsc9dr09bnax1b4plckjqlm-python3.6-python-mapnik-3.0.16
shrinking /nix/store/7x8cpf1fgbsc9dr09bnax1b4plckjqlm-python3.6-python-mapnik-3.0.16/lib/python3.6/site-packages/mapnik/_mapnik.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7x8cpf1fgbsc9dr09bnax1b4plckjqlm-python3.6-python-mapnik-3.0.16/lib
patching script interpreter paths in /nix/store/7x8cpf1fgbsc9dr09bnax1b4plckjqlm-python3.6-python-mapnik-3.0.16
checking for references to /build in /nix/store/7x8cpf1fgbsc9dr09bnax1b4plckjqlm-python3.6-python-mapnik-3.0.16...
/nix/store/kag9srg85j74m324hfv1fg0v72d59irx-python2.7-python-mapnik-3.0.16
/nix/store/7x8cpf1fgbsc9dr09bnax1b4plckjqlm-python3.6-python-mapnik-3.0.16
```
