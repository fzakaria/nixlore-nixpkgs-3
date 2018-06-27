From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.ocp-index: 1.1.5 -> 1.1.6
Date: Wed, 27 Jun 2018 14:51:27 +0000
Message-ID: <42630.c400701340@nixpkgs.nixlore.dev>
In-Reply-To: <42630@nixpkgs.nixlore.dev>
References: <42630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42630#issuecomment-400701340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42630&attempt_id=79cedb7c-8169-40cf-ae6c-1182a5b29ec6)

Attempted: ocamlPackages.ocp-index, ocamlPackages.ocp-indent, ocamlPackages.ocp-build, ocaml-top

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/myd7kf7rih00d5s4lmz4r5hav6ma8c5d-ocaml-top-1.1.4
shrinking /nix/store/myd7kf7rih00d5s4lmz4r5hav6ma8c5d-ocaml-top-1.1.4/bin/ocaml-top
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/myd7kf7rih00d5s4lmz4r5hav6ma8c5d-ocaml-top-1.1.4/lib  /nix/store/myd7kf7rih00d5s4lmz4r5hav6ma8c5d-ocaml-top-1.1.4/bin
patching script interpreter paths in /nix/store/myd7kf7rih00d5s4lmz4r5hav6ma8c5d-ocaml-top-1.1.4
checking for references to /build in /nix/store/myd7kf7rih00d5s4lmz4r5hav6ma8c5d-ocaml-top-1.1.4...
/nix/store/0rcm7d480drxfjsy6c95y4p3apfl85zg-ocaml4.05.0-ocp-index-1.1.6
/nix/store/cccwylcc1mqma9jh5z5iigixclmjq5nm-ocaml4.05.0-ocp-indent-1.6.1
/nix/store/6c8i1zbamw2xqvl6r3vf9q4i1n6x7nkq-ocaml4.05.0-ocp-build-1.99.19-beta
/nix/store/myd7kf7rih00d5s4lmz4r5hav6ma8c5d-ocaml-top-1.1.4
```
