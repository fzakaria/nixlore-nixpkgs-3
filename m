From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: 1.1.1 -> 1.2
Date: Sun, 26 Aug 2018 18:02:15 +0000
Message-ID: <45656.c416057132@nixpkgs.nixlore.dev>
In-Reply-To: <45656@nixpkgs.nixlore.dev>
References: <45656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45656#issuecomment-416057132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45656&attempt_id=095dc5dd-941e-4368-9430-522371bdb098)

Attempted: python2Packages.sympy, python3Packages.sympy

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2
gzipping man pages under /nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2/lib  /nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2/bin
patching script interpreter paths in /nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2
checking for references to /build in /nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2...
wrapping `/nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2/bin/isympy'...
/nix/store/y0znfril8zcmmgcvabl857kmaqimdn3k-python2.7-sympy-1.2
/nix/store/01f89qxp04vc0hprjh67x43rbl8dh5m9-python3.6-sympy-1.2
```
