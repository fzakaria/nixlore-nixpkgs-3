From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.psmt2-frontend: init at 0.1
Date: Tue, 26 Jun 2018 14:54:12 +0000
Message-ID: <42567.c400339240@nixpkgs.nixlore.dev>
In-Reply-To: <42567@nixpkgs.nixlore.dev>
References: <42567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42567#issuecomment-400339240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42567&attempt_id=6e34492e-5439-4c01-9c94-b93151f9bec0)

Attempted: ocamlPackages.psmt2-frontend

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hzqwbanf3271vwc203k9c3346vbylykx-ocaml4.05.0-psmt2-frontend-0.1
shrinking /nix/store/hzqwbanf3271vwc203k9c3346vbylykx-ocaml4.05.0-psmt2-frontend-0.1/lib/ocaml/4.05.0/site-lib/psmt2-frontend/psmt2Frontend.o
wrong ELF type
shrinking /nix/store/hzqwbanf3271vwc203k9c3346vbylykx-ocaml4.05.0-psmt2-frontend-0.1/lib/ocaml/4.05.0/site-lib/psmt2-frontend/psmt2Frontend.cmxs
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hzqwbanf3271vwc203k9c3346vbylykx-ocaml4.05.0-psmt2-frontend-0.1/lib
patching script interpreter paths in /nix/store/hzqwbanf3271vwc203k9c3346vbylykx-ocaml4.05.0-psmt2-frontend-0.1
checking for references to /build in /nix/store/hzqwbanf3271vwc203k9c3346vbylykx-ocaml4.05.0-psmt2-frontend-0.1...
wrong ELF type
/nix/store/hzqwbanf3271vwc203k9c3346vbylykx-ocaml4.05.0-psmt2-frontend-0.1
```
