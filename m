From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 19:50:53 +0000
Message-ID: <39660.c385201353@nixpkgs.nixlore.dev>
In-Reply-To: <39660@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#issuecomment-385201353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39660&attempt_id=2e713549-0ee0-40a9-9d10-e719877181d7)

Attempted: python2.pkgs.pymc3, python3.pkgs.pymc3

Partial log (click to expand)
```
Installing collected packages: pymc3
Successfully installed pymc3-3.2
/build/pymc3-3.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4nvjvgb3sphyvilgzyvnv5gin9ck4g6m-python3.6-pymc3-3.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nvjvgb3sphyvilgzyvnv5gin9ck4g6m-python3.6-pymc3-3.2/lib
patching script interpreter paths in /nix/store/4nvjvgb3sphyvilgzyvnv5gin9ck4g6m-python3.6-pymc3-3.2
checking for references to /build in /nix/store/4nvjvgb3sphyvilgzyvnv5gin9ck4g6m-python3.6-pymc3-3.2...
error: build of '/nix/store/9qd72anisb68aa83gqkz60aj8mpb080q-python2.7-pymc3-3.2.drv' failed
```
