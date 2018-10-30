From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: 1.2 -> 1.3
Date: Tue, 30 Oct 2018 12:19:00 +0000
Message-ID: <49452.c434278314@nixpkgs.nixlore.dev>
In-Reply-To: <49452@nixpkgs.nixlore.dev>
References: <49452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49452#issuecomment-434278314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49452&attempt_id=1b27dc12-7c99-441f-92ee-1f508b614d3b)

Attempted: python2.pkgs.sympy, python3.pkgs.sympy

Partial log (click to expand)
```
  The script isympy is installed in '/nix/store/glj2vs05ilrz3mgbzx866l5qbk2z1hz8-python3.6-sympy-1.3/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed sympy-1.3
/private/tmp/nix-build-python3.6-sympy-1.3.drv-0/sympy-1.3
post-installation fixup
gzipping man pages under /nix/store/glj2vs05ilrz3mgbzx866l5qbk2z1hz8-python3.6-sympy-1.3/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/glj2vs05ilrz3mgbzx866l5qbk2z1hz8-python3.6-sympy-1.3/lib  /nix/store/glj2vs05ilrz3mgbzx866l5qbk2z1hz8-python3.6-sympy-1.3/bin
patching script interpreter paths in /nix/store/glj2vs05ilrz3mgbzx866l5qbk2z1hz8-python3.6-sympy-1.3
wrapping `/nix/store/glj2vs05ilrz3mgbzx866l5qbk2z1hz8-python3.6-sympy-1.3/bin/isympy'...
```
