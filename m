From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 14:15:01 +0000
Message-ID: <39981.c401049801@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-401049801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39981&attempt_id=4744a8fe-f8ab-4cc2-83b6-670b95f3cfe9)

Attempted: sage.lib

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v92icw9c0xqhml86n5xl1yj7rsdd4q9q-pynac-0.7.16
shrinking /nix/store/v92icw9c0xqhml86n5xl1yj7rsdd4q9q-pynac-0.7.16/lib/libpynac.so.17.1.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v92icw9c0xqhml86n5xl1yj7rsdd4q9q-pynac-0.7.16/lib
patching script interpreter paths in /nix/store/v92icw9c0xqhml86n5xl1yj7rsdd4q9q-pynac-0.7.16
checking for references to /build in /nix/store/v92icw9c0xqhml86n5xl1yj7rsdd4q9q-pynac-0.7.16...
cannot build derivation '/nix/store/82rrk0bx5hjv91hbjsj9qfbyyrvjnv82-python2.7-sagelib-8.2.drv': 6 dependencies couldn't be built
error: build of '/nix/store/82rrk0bx5hjv91hbjsj9qfbyyrvjnv82-python2.7-sagelib-8.2.drv' failed
```
