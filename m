From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-import: 2.2 -> 2.3
Date: Sat, 21 Jul 2018 20:13:43 +0000
Message-ID: <43918.c406820864@nixpkgs.nixlore.dev>
In-Reply-To: <43918@nixpkgs.nixlore.dev>
References: <43918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43918#issuecomment-406820864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43918&attempt_id=f0b7682f-806d-458e-a676-e5c3e7a0bd61)

Attempted: passExtensions.pass-import

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3
gzipping man pages under /nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3/lib
patching script interpreter paths in /nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3
/nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3/lib/password-store/import/import.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/cwk98w55lb835dz6qvxzg5yr6n060r6d-python3-3.6.6-env/bin/python3"
/nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3/lib/password-store/extensions/import.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3...
/nix/store/4kfknmvd2nqzja9174d53qbdxl3bpyck-pass-import-2.3
```
