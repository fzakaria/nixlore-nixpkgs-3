From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.equations: enable for Coq 8.8
Date: Sun, 08 Jul 2018 12:04:55 +0000
Message-ID: <43216.c403283024@nixpkgs.nixlore.dev>
In-Reply-To: <43216@nixpkgs.nixlore.dev>
References: <43216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43216#issuecomment-403283024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43216&attempt_id=2860b39c-5a0a-4ca3-92de-ff29380f2bfd)

Attempted: coqPackages_8_8.equations

Partial log (click to expand)
```
make[1]: Entering directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i9k0psvqgh1fyz1s24jkgn6ilvsys23w-coq8.8-equations-1.0
shrinking /nix/store/i9k0psvqgh1fyz1s24jkgn6ilvsys23w-coq8.8-equations-1.0/lib/coq/8.8/user-contrib/Equations/equations_plugin.cmxs
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i9k0psvqgh1fyz1s24jkgn6ilvsys23w-coq8.8-equations-1.0/lib
patching script interpreter paths in /nix/store/i9k0psvqgh1fyz1s24jkgn6ilvsys23w-coq8.8-equations-1.0
checking for references to /build in /nix/store/i9k0psvqgh1fyz1s24jkgn6ilvsys23w-coq8.8-equations-1.0...
/nix/store/i9k0psvqgh1fyz1s24jkgn6ilvsys23w-coq8.8-equations-1.0
```
