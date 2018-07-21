From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Sat, 21 Jul 2018 14:15:45 +0000
Message-ID: <43823.c406799448@nixpkgs.nixlore.dev>
In-Reply-To: <43823@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#issuecomment-406799448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43823&attempt_id=9bcda895-c7c6-438f-b3e5-148abbef643a)

Attempted: pipenv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1/lib  /nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1/bin
patching script interpreter paths in /nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1
checking for references to /build in /nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1...
wrapping `/nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1/bin/pipenv-resolver'...
wrapping `/nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1/bin/pipenv'...
wrapping `/nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1/bin/pewtwo'...
/nix/store/zrfqif8p6agqqhykan7faf19x29kljx2-pipenv-2018.7.1
```
