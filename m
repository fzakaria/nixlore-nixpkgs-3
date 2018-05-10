From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-URI: 1.73 -> 1.74
Date: Thu, 10 May 2018 16:34:36 +0000
Message-ID: <40256.c388108988@nixpkgs.nixlore.dev>
In-Reply-To: <40256@nixpkgs.nixlore.dev>
References: <40256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40256#issuecomment-388108988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40256&attempt_id=51978453-83e1-4f0c-9b33-607d027dd34d)

Attempted: perlPackages.URI

Partial log (click to expand)
```
strip is /nix/store/3j464112pjp8gym60b88glvl2kmsn0ph-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7arpnmxf5cbqan34qwqgslzgj53gf7yp-perl-URI-1.74/lib
patching script interpreter paths in /nix/store/7arpnmxf5cbqan34qwqgslzgj53gf7yp-perl-URI-1.74
checking for references to /build in /nix/store/7arpnmxf5cbqan34qwqgslzgj53gf7yp-perl-URI-1.74...
shrinking RPATHs of ELF executables and libraries in /nix/store/z8d991ldv7qg60ywgxrrnqkqv4yj0nm6-perl-URI-1.74-devdoc
gzipping man pages under /nix/store/z8d991ldv7qg60ywgxrrnqkqv4yj0nm6-perl-URI-1.74-devdoc/share/man/
strip is /nix/store/3j464112pjp8gym60b88glvl2kmsn0ph-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/z8d991ldv7qg60ywgxrrnqkqv4yj0nm6-perl-URI-1.74-devdoc
checking for references to /build in /nix/store/z8d991ldv7qg60ywgxrrnqkqv4yj0nm6-perl-URI-1.74-devdoc...
/nix/store/7arpnmxf5cbqan34qwqgslzgj53gf7yp-perl-URI-1.74
```
