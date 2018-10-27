From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: switch to openblas and add test
Date: Sat, 27 Oct 2018 00:49:05 +0000
Message-ID: <49199.c433577406@nixpkgs.nixlore.dev>
In-Reply-To: <49199@nixpkgs.nixlore.dev>
References: <49199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49199#issuecomment-433577406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49199&attempt_id=dfa296b0-99b9-4b42-8d64-ee2c51ef822e)

Attempted: scalapack

Partial log (click to expand)
```
-- Installing: /nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2/lib/cmake/scalapack-2.0.2/scalapack-targets.cmake
-- Installing: /nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2/lib/cmake/scalapack-2.0.2/scalapack-targets-release.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2
shrinking /nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2/lib/libscalapack.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2/lib
patching script interpreter paths in /nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2
checking for references to /build in /nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2...
/nix/store/1dn6kqgg4d6as2l5kvnx8pfy44kfsdqm-scalapack-2.0.2
```
