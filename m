From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pykerberos, requests-kerberos, exchangelib
Date: Tue, 12 Jun 2018 17:14:43 +0000
Message-ID: <41892.c396666260@nixpkgs.nixlore.dev>
In-Reply-To: <41892@nixpkgs.nixlore.dev>
References: <41892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41892#issuecomment-396666260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41892&attempt_id=a2e559af-e7a3-4710-aa2e-3208d31120b9)

Attempted: pythonPackages.pykerberos, python3Packages.pykerberos

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.requests-pykerberos, pythonPackages.exchangelib, python3Packages.requests-pykerberos, python3Packages.exchangelib

Partial log (click to expand)
```
writing manifest file 'pykerberos.egg-info/SOURCES.txt'
running build_ext
copying build/lib.macosx-10.6-x86_64-3.6/kerberos.cpython-36m-darwin.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/85p2707zckc9rhh01w9yhllhawrbz0p1-python2.7-pykerberos-1.2.1
/nix/store/wi3maawlk2d7zkahghx2r34hg2x0alj5-python3.6-pykerberos-1.2.1
```
