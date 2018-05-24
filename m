From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.earley_ocaml: init at 1.0.2
Date: Thu, 24 May 2018 04:54:20 +0000
Message-ID: <40884.c391587734@nixpkgs.nixlore.dev>
In-Reply-To: <40884@nixpkgs.nixlore.dev>
References: <40884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40884#issuecomment-391587734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40884&attempt_id=0c3895c3-ac63-41c2-a780-7bb9b63a10b5)

Attempted: ocamlPackages.earley_ocaml

Partial log (click to expand)
```
Installed /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2/lib/ocaml/4.05.0/site-lib/earley_ocaml/META
install -m 755 pa_ocaml /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2
shrinking /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2/bin/pa_ocaml
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2/lib  /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2/bin
patching script interpreter paths in /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2
checking for references to /build in /nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2...
/nix/store/4qxas3nknf0xfa7lpny5yindi83nj1rr-ocaml4.05.0-earley_ocaml-1.0.2
```
