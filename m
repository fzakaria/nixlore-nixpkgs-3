From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ase: 3.16.2 -> 3.17.0
Date: Mon, 26 Nov 2018 01:11:13 +0000
Message-ID: <50645.c441491647@nixpkgs.nixlore.dev>
In-Reply-To: <50645@nixpkgs.nixlore.dev>
References: <50645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50645#issuecomment-441491647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: unexpected build failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50645&attempt_id=0a1e377e-22e1-479c-b902-ae9fa7d41501)

Attempted: python3Packages.boltztrap2, python3Packages.dftfit, python3Packages.lammps-cython

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.boltztrap2, pythonPackages.dftfit, pythonPackages.lammps-cython

Partial log (click to expand)
```
creating build/bdist.linux-aarch64/wheel/libfuturize
creating build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/__init__.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/fix_absolute_import.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/fix_add__future__imports_except_unicode_literals.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/fix_basestring.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/fix_bytes.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/fix_cmp.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/fix_division.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
copying build/lib/libfuturize/fixes/fix_division_safe.py -> build/bdist.linux-aarch64/wheel/libfuturize/fixes
```
