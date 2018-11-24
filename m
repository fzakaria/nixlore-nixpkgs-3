From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj: 1.9.5.1 -> unstable-2018-11-13
Date: Sat, 24 Nov 2018 21:06:10 +0000
Message-ID: <50982.c441395758@nixpkgs.nixlore.dev>
In-Reply-To: <50982@nixpkgs.nixlore.dev>
References: <50982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50982#issuecomment-441395758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50982&attempt_id=d92d2000-9a45-4df4-abb5-004de1f61008)

Attempted: pythonPackages.pyproj, python3Packages.pyproj, pythonPackages.owslib, python3Packages.owslib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gn78qv7b33kicqv3yi499pwcqbkdvkqx-python3.7-OWSLib-0.17.0
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gn78qv7b33kicqv3yi499pwcqbkdvkqx-python3.7-OWSLib-0.17.0/lib
patching script interpreter paths in /nix/store/gn78qv7b33kicqv3yi499pwcqbkdvkqx-python3.7-OWSLib-0.17.0
checking for references to /build in /nix/store/gn78qv7b33kicqv3yi499pwcqbkdvkqx-python3.7-OWSLib-0.17.0...
pytestcachePhase
/nix/store/2a9wc1i6fkk7zh29sa8ap99l2v8y4zva-python2.7-pyproj-unstable-2018-11-13
/nix/store/sz295a21m51gw89ix9ncv97chs7y3919-python3.7-pyproj-unstable-2018-11-13
/nix/store/kfp325mwjkjx14kick8siqyr642p98md-python2.7-OWSLib-0.17.0
/nix/store/gn78qv7b33kicqv3yi499pwcqbkdvkqx-python3.7-OWSLib-0.17.0
```
