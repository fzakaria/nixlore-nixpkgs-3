From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: 1.1.1 -> 1.2
Date: Sun, 26 Aug 2018 18:01:31 +0000
Message-ID: <45656.c416057071@nixpkgs.nixlore.dev>
In-Reply-To: <45656@nixpkgs.nixlore.dev>
References: <45656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45656#issuecomment-416057071
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45656&attempt_id=313e7a05-f889-4d19-bb93-b5221755e656)

Attempted: python2Packages.sympy, python3Packages.sympy

Partial log (click to expand)
```
  The script isympy is installed in '/nix/store/l3jyy1ha6hzqz63bj1c3di43k87i2vv4-python3.6-sympy-1.2/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed sympy-1.2
/private/tmp/nix-build-python3.6-sympy-1.2.drv-0/sympy-1.2
post-installation fixup
gzipping man pages under /nix/store/l3jyy1ha6hzqz63bj1c3di43k87i2vv4-python3.6-sympy-1.2/share/man/
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l3jyy1ha6hzqz63bj1c3di43k87i2vv4-python3.6-sympy-1.2/lib  /nix/store/l3jyy1ha6hzqz63bj1c3di43k87i2vv4-python3.6-sympy-1.2/bin
patching script interpreter paths in /nix/store/l3jyy1ha6hzqz63bj1c3di43k87i2vv4-python3.6-sympy-1.2
wrapping `/nix/store/l3jyy1ha6hzqz63bj1c3di43k87i2vv4-python3.6-sympy-1.2/bin/isympy'...
```
