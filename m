From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.0 -> 1.7.1
Date: Mon, 07 May 2018 03:29:25 +0000
Message-ID: <40060.c386948035@nixpkgs.nixlore.dev>
In-Reply-To: <40060@nixpkgs.nixlore.dev>
References: <40060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40060#issuecomment-386948035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40060&attempt_id=5cc9c88d-1964-48e2-8ee8-4e05f1069f06)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7k9y7ddnc54ylkiji5ipii6pljwlnysp-unbound-1.7.1-lib/lib
patching script interpreter paths in /nix/store/7k9y7ddnc54ylkiji5ipii6pljwlnysp-unbound-1.7.1-lib
checking for references to /build in /nix/store/7k9y7ddnc54ylkiji5ipii6pljwlnysp-unbound-1.7.1-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/4bfdi0w2d9w3gz4mqbmh1z0w788cdzmw-unbound-1.7.1-man
gzipping man pages under /nix/store/4bfdi0w2d9w3gz4mqbmh1z0w788cdzmw-unbound-1.7.1-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4bfdi0w2d9w3gz4mqbmh1z0w788cdzmw-unbound-1.7.1-man
checking for references to /build in /nix/store/4bfdi0w2d9w3gz4mqbmh1z0w788cdzmw-unbound-1.7.1-man...
/nix/store/456crrnsgkrbicb54bwrwwl76n2645gq-unbound-1.7.1
```
