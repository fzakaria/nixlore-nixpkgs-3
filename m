From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: init at 0.0.8
Date: Tue, 10 Jul 2018 23:13:52 +0000
Message-ID: <43212.c403994803@nixpkgs.nixlore.dev>
In-Reply-To: <43212@nixpkgs.nixlore.dev>
References: <43212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43212#issuecomment-403994803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43212&attempt_id=2fd54a31-7c33-43e4-8ab8-fcf3654f02da)

Attempted: pyre

Partial log (click to expand)
```
findlib: [WARNING] Interface topdirs.cmi occurs in several directories: /nix/store/ap53zfjybabp1zbwjjcjrw5c7nrl2166-ocaml-4.06.1/lib/ocaml/compiler-libs, /nix/store/ap53zfjybabp1zbwjjcjrw5c7nrl2166-ocaml-4.06.1/lib/ocaml
findlib: [WARNING] Interface main.cmi occurs in several directories: ., /nix/store/ap53zfjybabp1zbwjjcjrw5c7nrl2166-ocaml-4.06.1/lib/ocaml/compiler-libs
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sx7460l47a04gwyyid2icklm7ygz6r0x-pyre-0.0.8
shrinking /nix/store/sx7460l47a04gwyyid2icklm7ygz6r0x-pyre-0.0.8/bin/pyre
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sx7460l47a04gwyyid2icklm7ygz6r0x-pyre-0.0.8/bin
patching script interpreter paths in /nix/store/sx7460l47a04gwyyid2icklm7ygz6r0x-pyre-0.0.8
checking for references to /build in /nix/store/sx7460l47a04gwyyid2icklm7ygz6r0x-pyre-0.0.8...
```
