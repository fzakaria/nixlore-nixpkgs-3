From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Mon, 19 Nov 2018 15:33:42 +0000
Message-ID: <50699.c439933933@nixpkgs.nixlore.dev>
In-Reply-To: <50699@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#issuecomment-439933933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50699&attempt_id=34bbdbe5-2779-44ec-8c2a-7898780bfae9)

Attempted: python2.pkgs.pymssql, python3.pkgs.pymssql

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ximijw720yrzzawd0b77c7k7l7aihn90-python3.6-pymssql-2.1.4
shrinking /nix/store/ximijw720yrzzawd0b77c7k7l7aihn90-python3.6-pymssql-2.1.4/lib/python3.6/site-packages/_mssql.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/ximijw720yrzzawd0b77c7k7l7aihn90-python3.6-pymssql-2.1.4/lib/python3.6/site-packages/pymssql.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ximijw720yrzzawd0b77c7k7l7aihn90-python3.6-pymssql-2.1.4/lib
patching script interpreter paths in /nix/store/ximijw720yrzzawd0b77c7k7l7aihn90-python3.6-pymssql-2.1.4
checking for references to /build in /nix/store/ximijw720yrzzawd0b77c7k7l7aihn90-python3.6-pymssql-2.1.4...
/nix/store/9l1v0vn7b2h0p4alhqhri7wk825r9z2k-python2.7-pymssql-2.1.4
/nix/store/ximijw720yrzzawd0b77c7k7l7aihn90-python3.6-pymssql-2.1.4
```
