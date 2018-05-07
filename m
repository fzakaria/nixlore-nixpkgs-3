From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.590 -> 0.600
Date: Mon, 07 May 2018 07:31:21 +0000
Message-ID: <40077.c386982911@nixpkgs.nixlore.dev>
In-Reply-To: <40077@nixpkgs.nixlore.dev>
References: <40077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40077#issuecomment-386982911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40077&attempt_id=6345a7d8-4cf5-496f-ab33-ea88124af522)

Attempted: mypy

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/lib  /nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/bin
patching script interpreter paths in /nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600
/nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/lib/mypy/typeshed/tests/mypy_test.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/lib/mypy/typeshed/tests/mypy_selftest.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/lib/mypy/typeshed/tests/pytype_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python"
checking for references to /build in /nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600...
wrapping `/nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/bin/dmypy'...
wrapping `/nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/bin/mypy'...
wrapping `/nix/store/vzgfxa5pw3dprk1afv5r55kzhld2bkhw-mypy-0.600/bin/stubgen'...
```
