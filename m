From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pykerberos, requests-kerberos, exchangelib
Date: Tue, 12 Jun 2018 17:14:11 +0000
Message-ID: <41892.c396666116@nixpkgs.nixlore.dev>
In-Reply-To: <41892@nixpkgs.nixlore.dev>
References: <41892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41892#issuecomment-396666116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41892&attempt_id=bcf1d675-2f4d-4a33-9fa1-027f24addbb5)

Attempted: pythonPackages.pykerberos, python3Packages.pykerberos

The following builds were skipped because they don't evaluate on aarch64-linux: pythonPackages.requests-pykerberos, pythonPackages.exchangelib, python3Packages.requests-pykerberos, python3Packages.exchangelib

Partial log (click to expand)
```
writing manifest file 'pykerberos.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/kerberos.cpython-36m-aarch64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/garxvnz9mjdakhpq2np2bi94l1mrsp7q-python2.7-pykerberos-1.2.1
/nix/store/mazzkl0br0jx93nlca4bf3zix5yndysi-python3.6-pykerberos-1.2.1
```
