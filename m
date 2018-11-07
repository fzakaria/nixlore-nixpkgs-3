From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.ssreflect: refactor choice of source version
Date: Wed, 07 Nov 2018 09:09:51 +0000
Message-ID: <49780.c436555025@nixpkgs.nixlore.dev>
In-Reply-To: <49780@nixpkgs.nixlore.dev>
References: <49780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49780#issuecomment-436555025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49780&attempt_id=76cf4287-2f99-4fdb-938d-6be02573bf73)

Attempted: coqPackages.ssreflect

The following builds were skipped because they don't evaluate on aarch64-linux: coqPackages_8_5.ssreflect

Partial log (click to expand)
```
INSTALL ssrmatching.glob /nix/store/aq4napq6ykqv23028922wx16j9889liz-coq8.8-ssreflect-1.7.0/lib/coq/8.8/user-contrib/mathcomp/ssreflect/
make[1]: Entering directory '/build/source/mathcomp/ssreflect'
make[1]: Leaving directory '/build/source/mathcomp/ssreflect'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aq4napq6ykqv23028922wx16j9889liz-coq8.8-ssreflect-1.7.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aq4napq6ykqv23028922wx16j9889liz-coq8.8-ssreflect-1.7.0/lib
patching script interpreter paths in /nix/store/aq4napq6ykqv23028922wx16j9889liz-coq8.8-ssreflect-1.7.0
checking for references to /build in /nix/store/aq4napq6ykqv23028922wx16j9889liz-coq8.8-ssreflect-1.7.0...
/nix/store/aq4napq6ykqv23028922wx16j9889liz-coq8.8-ssreflect-1.7.0
```
