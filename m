From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ase: 3.16.2 -> 3.17.0
Date: Sun, 18 Nov 2018 23:48:06 +0000
Message-ID: <50645.c439737275@nixpkgs.nixlore.dev>
In-Reply-To: <50645@nixpkgs.nixlore.dev>
References: <50645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50645#issuecomment-439737275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50645&attempt_id=2b00b340-2993-4bfd-9f4b-8be9b54d1e93)

Attempted: python36Packages.ase

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0
checking for references to /build in /nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0...
wrapping `/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/bin/ase-info'...
wrapping `/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/bin/ase-db'...
wrapping `/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/bin/ase-gui'...
wrapping `/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/bin/ase-build'...
wrapping `/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/bin/ase'...
wrapping `/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/bin/ase-run'...
cannot link '/nix/store/.links/1yfiyxzxx6as9h19brbr5jypa68cm91x0jlj1kgijf3r9rkdin1i' to '/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/lib/python3.6/site-packages/ase/utils/timing.py': No space left on device
cannot link '/nix/store/.links/0qa5y663icvmwqawn9xr85l40dnswmrjzczda5p3vz3km0xvaznz' to '/nix/store/2vy3pl44jrzj45kx10nndyk7zbpd6cy6-python3.6-ase-3.17.0/lib/python3.6/site-packages/ase/db/__pycache__/__init__.cpython-36.pyc': No space left on device
```
