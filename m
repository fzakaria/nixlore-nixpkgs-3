From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj: 1.9.5.1 -> unstable-2018-11-13
Date: Sat, 24 Nov 2018 21:06:17 +0000
Message-ID: <50982.c441395769@nixpkgs.nixlore.dev>
In-Reply-To: <50982@nixpkgs.nixlore.dev>
References: <50982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50982#issuecomment-441395769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50982&attempt_id=9bd0c230-5e87-43ad-8eb5-0715ede86c06)

Attempted: pythonPackages.pyproj, python3Packages.pyproj, pythonPackages.owslib, python3Packages.owslib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ip92ydbl1r79fij9w4yy3n6gpgqkjg7k-python2.7-OWSLib-0.17.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ip92ydbl1r79fij9w4yy3n6gpgqkjg7k-python2.7-OWSLib-0.17.0/lib
patching script interpreter paths in /nix/store/ip92ydbl1r79fij9w4yy3n6gpgqkjg7k-python2.7-OWSLib-0.17.0
checking for references to /build in /nix/store/ip92ydbl1r79fij9w4yy3n6gpgqkjg7k-python2.7-OWSLib-0.17.0...
pytestcachePhase
/nix/store/gfqh1icgn3l4hrhazzgwandw34p9liqn-python2.7-pyproj-unstable-2018-11-13
/nix/store/rpha9710ic4jpc6352ws3i16iwqqq261-python3.7-pyproj-unstable-2018-11-13
/nix/store/ip92ydbl1r79fij9w4yy3n6gpgqkjg7k-python2.7-OWSLib-0.17.0
/nix/store/czfmhkvn7wcsph8b6igv0icdv2m57wby-python3.7-OWSLib-0.17.0
```
