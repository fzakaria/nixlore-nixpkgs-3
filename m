From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sympy: 1.2 -> 1.3
Date: Tue, 30 Oct 2018 12:19:15 +0000
Message-ID: <49452.c434278385@nixpkgs.nixlore.dev>
In-Reply-To: <49452@nixpkgs.nixlore.dev>
References: <49452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49452#issuecomment-434278385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49452&attempt_id=122caa36-df79-44b1-9835-45881f5bc8b0)

Attempted: python2.pkgs.sympy, python3.pkgs.sympy

Partial log (click to expand)
```
Successfully installed sympy-1.3
/build/sympy-1.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c5wdprdrqlxj0nfzs09kfplr2g6rzz6d-python3.6-sympy-1.3
gzipping man pages under /nix/store/c5wdprdrqlxj0nfzs09kfplr2g6rzz6d-python3.6-sympy-1.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5wdprdrqlxj0nfzs09kfplr2g6rzz6d-python3.6-sympy-1.3/lib  /nix/store/c5wdprdrqlxj0nfzs09kfplr2g6rzz6d-python3.6-sympy-1.3/bin
patching script interpreter paths in /nix/store/c5wdprdrqlxj0nfzs09kfplr2g6rzz6d-python3.6-sympy-1.3
checking for references to /build in /nix/store/c5wdprdrqlxj0nfzs09kfplr2g6rzz6d-python3.6-sympy-1.3...
wrapping `/nix/store/c5wdprdrqlxj0nfzs09kfplr2g6rzz6d-python3.6-sympy-1.3/bin/isympy'...
```
