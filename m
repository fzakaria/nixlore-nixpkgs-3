From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyodbc: fix build
Date: Sat, 15 Sep 2018 15:48:56 +0000
Message-ID: <46703.c421589774@nixpkgs.nixlore.dev>
In-Reply-To: <46703@nixpkgs.nixlore.dev>
References: <46703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46703#issuecomment-421589774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46703&attempt_id=e6d79138-2bbe-45fa-9066-78610105443f)

Attempted: python27Packages.pyodbc, python36Packages.pyodbc

Partial log (click to expand)
```
/build/pyodbc-4.0.24
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pgfsk51m1wwwk2a2q6ibmnj9awvnw882-python3.6-pyodbc-4.0.24
shrinking /nix/store/pgfsk51m1wwwk2a2q6ibmnj9awvnw882-python3.6-pyodbc-4.0.24/lib/python3.6/site-packages/pyodbc.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pgfsk51m1wwwk2a2q6ibmnj9awvnw882-python3.6-pyodbc-4.0.24/lib
patching script interpreter paths in /nix/store/pgfsk51m1wwwk2a2q6ibmnj9awvnw882-python3.6-pyodbc-4.0.24
checking for references to /build in /nix/store/pgfsk51m1wwwk2a2q6ibmnj9awvnw882-python3.6-pyodbc-4.0.24...
/nix/store/h0cp9ld68v85ld2gc87kklfl9x7c9fg5-python2.7-pyodbc-4.0.24
/nix/store/pgfsk51m1wwwk2a2q6ibmnj9awvnw882-python3.6-pyodbc-4.0.24
```
