From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.psmt2-frontend: init at 0.1
Date: Tue, 26 Jun 2018 14:54:43 +0000
Message-ID: <42567.c400339443@nixpkgs.nixlore.dev>
In-Reply-To: <42567@nixpkgs.nixlore.dev>
References: <42567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42567#issuecomment-400339443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42567&attempt_id=60fed4cf-1ee2-41f5-a401-f2611b047ba9)

Attempted: ocamlPackages.psmt2-frontend

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5rn6kjnnz5cffmszmgp39b76jpgyhjfx-ocaml4.06.1-psmt2-frontend-0.1
shrinking /nix/store/5rn6kjnnz5cffmszmgp39b76jpgyhjfx-ocaml4.06.1-psmt2-frontend-0.1/lib/ocaml/4.06.1/site-lib/psmt2-frontend/psmt2Frontend.cmxs
shrinking /nix/store/5rn6kjnnz5cffmszmgp39b76jpgyhjfx-ocaml4.06.1-psmt2-frontend-0.1/lib/ocaml/4.06.1/site-lib/psmt2-frontend/psmt2Frontend.o
wrong ELF type
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rn6kjnnz5cffmszmgp39b76jpgyhjfx-ocaml4.06.1-psmt2-frontend-0.1/lib
patching script interpreter paths in /nix/store/5rn6kjnnz5cffmszmgp39b76jpgyhjfx-ocaml4.06.1-psmt2-frontend-0.1
checking for references to /build in /nix/store/5rn6kjnnz5cffmszmgp39b76jpgyhjfx-ocaml4.06.1-psmt2-frontend-0.1...
wrong ELF type
/nix/store/5rn6kjnnz5cffmszmgp39b76jpgyhjfx-ocaml4.06.1-psmt2-frontend-0.1
```
