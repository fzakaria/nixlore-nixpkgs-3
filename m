From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miller: 5.3.0 -> 5.4.0
Date: Sat, 27 Oct 2018 11:17:36 +0000
Message-ID: <49239.c433611901@nixpkgs.nixlore.dev>
In-Reply-To: <49239@nixpkgs.nixlore.dev>
References: <49239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49239#issuecomment-433611901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49239&attempt_id=d49bad04-5e9a-448a-9dcd-55a7376cf075)

Attempted: miller

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q7s6hnwm9fk4c853xk9mhwlf2wdiabmw-miller-5.4.0
shrinking /nix/store/q7s6hnwm9fk4c853xk9mhwlf2wdiabmw-miller-5.4.0/bin/mlr
gzipping man pages under /nix/store/q7s6hnwm9fk4c853xk9mhwlf2wdiabmw-miller-5.4.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q7s6hnwm9fk4c853xk9mhwlf2wdiabmw-miller-5.4.0/bin
patching script interpreter paths in /nix/store/q7s6hnwm9fk4c853xk9mhwlf2wdiabmw-miller-5.4.0
checking for references to /build in /nix/store/q7s6hnwm9fk4c853xk9mhwlf2wdiabmw-miller-5.4.0...
```
