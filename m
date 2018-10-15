From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasktags: remove dontCheck
Date: Mon, 15 Oct 2018 16:13:10 +0000
Message-ID: <47111.c429917218@nixpkgs.nixlore.dev>
In-Reply-To: <47111@nixpkgs.nixlore.dev>
References: <47111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47111#issuecomment-429917218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47111&attempt_id=9744343d-b754-4164-b6d0-fe1d9a251a35)

Attempted: haskellPackages.hasktags

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vcbnhiajlapx5cm20kx4f3h9b49wacw-hasktags-0.71.2/lib  /nix/store/7vcbnhiajlapx5cm20kx4f3h9b49wacw-hasktags-0.71.2/bin
patching script interpreter paths in /nix/store/7vcbnhiajlapx5cm20kx4f3h9b49wacw-hasktags-0.71.2
checking for references to /build in /nix/store/7vcbnhiajlapx5cm20kx4f3h9b49wacw-hasktags-0.71.2...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/k37qpqym5bm50kljd4b53f9g9gb9iami-hasktags-0.71.2-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k37qpqym5bm50kljd4b53f9g9gb9iami-hasktags-0.71.2-doc
checking for references to /build in /nix/store/k37qpqym5bm50kljd4b53f9g9gb9iami-hasktags-0.71.2-doc...
/nix/store/7vcbnhiajlapx5cm20kx4f3h9b49wacw-hasktags-0.71.2
```
