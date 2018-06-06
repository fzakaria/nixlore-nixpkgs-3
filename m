From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.functory: 0.5 -> 0.6
Date: Wed, 06 Jun 2018 20:15:06 +0000
Message-ID: <41596.c395198989@nixpkgs.nixlore.dev>
In-Reply-To: <41596@nixpkgs.nixlore.dev>
References: <41596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41596#issuecomment-395198989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41596&attempt_id=8f375f2e-eefd-447b-9d38-bea3af7ca85d)

Attempted: ocamlPackages.functory, cubicle

Partial log (click to expand)
```
Installation completed in /nix/store/diyxv36vrxy1dzgqzhjr4xrg96binzhz-cubicle-1.1.1/bin. You may want to copy (doc/)emacs/cubicle-mode.el in your emacs.d if you use Emacs.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/diyxv36vrxy1dzgqzhjr4xrg96binzhz-cubicle-1.1.1
shrinking /nix/store/diyxv36vrxy1dzgqzhjr4xrg96binzhz-cubicle-1.1.1/bin/cubicle
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/diyxv36vrxy1dzgqzhjr4xrg96binzhz-cubicle-1.1.1/bin
patching script interpreter paths in /nix/store/diyxv36vrxy1dzgqzhjr4xrg96binzhz-cubicle-1.1.1
checking for references to /build in /nix/store/diyxv36vrxy1dzgqzhjr4xrg96binzhz-cubicle-1.1.1...
/nix/store/kpymp9n03w2igcbgzhg6k6j4m152pj63-ocaml4.05.0-functory-0.6
/nix/store/diyxv36vrxy1dzgqzhjr4xrg96binzhz-cubicle-1.1.1
```
