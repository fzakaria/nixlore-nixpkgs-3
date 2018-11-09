From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pyfiglet: 0.7.5 -> 0.7.6
Date: Fri, 09 Nov 2018 05:40:41 +0000
Message-ID: <49985.c437256389@nixpkgs.nixlore.dev>
In-Reply-To: <49985@nixpkgs.nixlore.dev>
References: <49985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49985#issuecomment-437256389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49985&attempt_id=8d8840e2-ecd7-4093-a393-7560b76fb3bb)

Attempted: python36Packages.pyfiglet

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pyfiglet-0.7.6
/build/pyfiglet-0.7.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9cdldir8zgrv6bm9yvi711w9sqr26jmg-python3.6-pyfiglet-0.7.6
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cdldir8zgrv6bm9yvi711w9sqr26jmg-python3.6-pyfiglet-0.7.6/lib  /nix/store/9cdldir8zgrv6bm9yvi711w9sqr26jmg-python3.6-pyfiglet-0.7.6/bin
patching script interpreter paths in /nix/store/9cdldir8zgrv6bm9yvi711w9sqr26jmg-python3.6-pyfiglet-0.7.6
checking for references to /build in /nix/store/9cdldir8zgrv6bm9yvi711w9sqr26jmg-python3.6-pyfiglet-0.7.6...
wrapping `/nix/store/9cdldir8zgrv6bm9yvi711w9sqr26jmg-python3.6-pyfiglet-0.7.6/bin/pyfiglet'...
```
