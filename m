From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libais: 0.16 -> 0.17
Date: Wed, 11 Apr 2018 15:19:03 +0000
Message-ID: <37876.c380490808@nixpkgs.nixlore.dev>
In-Reply-To: <37876@nixpkgs.nixlore.dev>
References: <37876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37876#issuecomment-380490808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37876&attempt_id=79fb4a83-e5b4-430e-a4e7-79241f5b9b79)

Attempted: python2.pkgs.libais, python3.pkgs.libais

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17
shrinking /nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17/lib/python3.6/site-packages/_ais.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17/lib  /nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17/bin
patching script interpreter paths in /nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17
checking for references to /build in /nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17...
wrapping `/nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17/bin/libais_stats'...
wrapping `/nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17/bin/aisdecode'...
/nix/store/8vwf6vxlmnhsdcvhnl1dkzm8jyg3qf1b-python2.7-libais-0.17
/nix/store/48px8g36621kyb011ca4kxsymncprknh-python3.6-libais-0.17
```
